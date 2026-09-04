"""Exercise the real helper against disposable Git repositories, without network."""

import os
from pathlib import Path
import subprocess
import tempfile
import unittest

SCRIPT = Path(__file__).resolve().parents[1] / "agent-memory.sh"
CANONICAL = "refs/notes/agent-memory"
BASH = os.environ.get("AGENT_MEMORY_TEST_BASH", "/bin/bash")


class AgentMemoryTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(prefix="agent-memory-test-")
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.repo = self.root / "repo"
        self.repo.mkdir()
        self.env = {k: v for k, v in os.environ.items() if not k.startswith("GIT_")}
        self.env.update({
            "GIT_CONFIG_NOSYSTEM": "1", "GIT_CONFIG_GLOBAL": os.devnull,
            "GIT_AUTHOR_NAME": "Skill Test", "GIT_COMMITTER_NAME": "Skill Test",
            "GIT_AUTHOR_EMAIL": "test@example.invalid",
            "GIT_COMMITTER_EMAIL": "test@example.invalid",
            "LC_ALL": "C", "TMPDIR": str(self.root),
        })
        self.git("-c", "init.defaultBranch=main", "init", "-q", "--template=")
        self.git("commit", "--allow-empty", "-qm", "Initial full subject with spaces")

    def run_command(self, *args, input=None, cwd=None, check=True):
        result = subprocess.run(args, cwd=cwd or self.repo, env=self.env,
                                input=input, capture_output=True, text=True)
        if check:
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        return result

    def git(self, *args, **kwargs):
        return self.run_command("git", *args, **kwargs)

    def helper(self, *args, **kwargs):
        return self.run_command(BASH, str(SCRIPT), *args, **kwargs)

    def labels(self, task="task", variant="variant", status="in_progress"):
        return (f"---\ntask_id: {task}\nhypothesis_hash: {variant}\n"
                f"status: {status}\n---\n\n## Context\nIntentional comparison.\n")

    def test_preserves_existing_note_until_explicit_replacement(self):
        self.helper("write", input="First handoff\n")
        result = self.helper("write-message", "Accidental replacement", check=False)
        self.assertNotEqual(result.returncode, 0)
        self.assertEqual(self.helper("read").stdout, "First handoff\n")
        self.helper("write", "--replace", input="Reconciled handoff\n")
        self.assertEqual(self.helper("read").stdout, "Reconciled handoff\n")

    def test_empty_and_ambiguous_messages_do_not_remove_existing_note(self):
        self.helper("write-message", "Keep this")
        for args, content in [(("write", "--replace"), " \t\n"),
                              (("write-message", "--replace", "a", "b"), None)]:
            self.assertNotEqual(self.helper(*args, input=content, check=False).returncode, 0)
        self.assertEqual(self.helper("read").stdout, "Keep this\n")

    def test_literal_content_and_default_notes_ref_are_preserved(self):
        self.git("notes", "--ref=refs/notes/commits", "add", "-m", "Other tool")
        content = "--replace\n$(do-not-run) `literal`\n\n## Context\nUnicode: 가설\n"
        self.helper("write-message", "--", content)
        self.assertEqual(self.helper("read").stdout, content)
        self.assertEqual(self.git("notes", "--ref=refs/notes/commits", "show").stdout,
                         "Other tool\n")

    def test_markdown_hard_breaks_and_interior_blank_lines_are_preserved(self):
        content = "First line  \nSecond line\n\n\nThird line\n"
        self.helper("write", input=content)
        self.assertEqual(self.helper("read").stdout, content)

    def test_init_is_idempotent_and_preserves_display_refs(self):
        self.git("config", "--add", "notes.displayRef", "refs/notes/existing")
        self.helper("init")
        self.helper("init")
        self.assertEqual(self.git("config", "--get-all", "notes.displayRef").stdout.splitlines(),
                         ["refs/notes/existing", CANONICAL])

    def test_agent_namespaces_and_invalid_ids(self):
        self.helper("write-agent", "alice", input="Alice handoff")
        self.helper("write-agent-message", "bob", "Bob handoff")
        self.assertEqual(self.helper("read-agent", "alice").stdout, "Alice handoff\n")
        self.assertNotEqual(self.helper("write-agent-message", "alice", "Overwrite", check=False).returncode, 0)
        self.helper("write-agent-message", "alice", "--replace", "Updated Alice")
        self.assertEqual(self.helper("read-agent", "bob").stdout, "Bob handoff\n")
        for aid in [".hidden", "bad..id", "bad.lock", "a/b", "trailing."]:
            self.assertNotEqual(self.helper("write-agent-message", aid, "No", check=False).returncode, 0)
        self.assertEqual(self.helper("list-agents").stdout.splitlines(), ["alice", "bob"])
        self.assertEqual(self.helper("exists", check=False).returncode, 1)

    def test_history_is_commit_scoped_and_subject_is_not_truncated(self):
        first = self.git("rev-parse", "HEAD").stdout.strip()
        self.helper("write-message", "Old context")
        self.git("commit", "--allow-empty", "-qm", "Next change")
        self.assertIn("No agent memory", self.helper("read").stdout)
        self.assertEqual(self.helper("show", first).stdout, "Old context\n")
        history = self.helper("log", "--last", "2").stdout
        self.assertIn("Initial full subject with spaces", history)
        self.assertIn("Old context", history)
        for args in [("show", "--help"), ("show", "missing-ref"),
                     ("log", "--last"), ("log", "--last", "0")]:
            self.assertNotEqual(self.helper(*args, check=False).returncode, 0)

    def test_invalid_head_is_not_reported_as_missing_note(self):
        empty = self.root / "empty"
        empty.mkdir()
        self.git("init", "-q", "--template=", cwd=empty)
        for args in [("read",), ("read-agent", "alice"), ("write-message", "No commit")]:
            result = self.helper(*args, cwd=empty, check=False)
            self.assertNotEqual(result.returncode, 0)
            self.assertNotIn("No agent memory", result.stdout)

    def test_non_repository_error_is_distinct_from_absent_note(self):
        result = self.helper("exists", cwd=self.root, check=False)
        self.assertNotIn(result.returncode, (0, 1))

    def test_log_preserves_note_that_looks_like_an_echo_option(self):
        self.helper("write-message", "--", "-n")
        self.assertIn("\n-n\n", self.helper("log").stdout)

    def test_broken_note_object_is_an_error(self):
        self.helper("write-message", "Stored context")
        blob = self.git("notes", f"--ref={CANONICAL}", "list", "HEAD").stdout.strip()
        (self.repo / ".git" / "objects" / blob[:2] / blob[2:]).unlink()
        for args in [("read",), ("exists",), ("log",)]:
            result = self.helper(*args, check=False)
            self.assertNotEqual(result.returncode, 0)
            self.assertNotIn("No agent memory", result.stdout)

    def test_aggregate_reports_labels_without_quality_judgments(self):
        self.helper("write-agent", "alice", input=self.labels(status="done"))
        self.helper("write-agent", "bob", input=self.labels())
        self.helper("write-agent", "carol", input=self.labels(variant="different"))
        result = self.helper("aggregate").stdout
        self.assertIn("possible_overlap: task_id=task hypothesis_hash=variant agents=2", result)
        self.assertIn("parallel_variants: task_id=task", result)
        self.assertNotIn("wasteful_duplicate", result)
        self.assertNotIn("healthy_parallel", result)
        self.git("commit", "--allow-empty", "-qm", "Different target")
        self.assertIn("no per-agent notes", self.helper("aggregate").stdout)

    def test_unsupported_labels_do_not_create_overlap(self):
        invalid = ["task # comment", "[task]", "task\ttail", "\"escaped\\nvalue\""]
        for i, value in enumerate(invalid):
            self.helper("write-agent", f"agent{i}", input=self.labels(task=value))
        self.helper("write-agent", "duplicate", input="---\ntask_id: task\ntask_id: task\nhypothesis_hash: variant\n---\nBody")
        self.helper("write-agent", "unclosed", input="---\ntask_id: task\nhypothesis_hash: variant\nBody")
        result = self.helper("aggregate").stdout
        self.assertIn("insufficient_data", result)
        self.assertNotIn("possible_overlap:", result)
        self.assertNotIn("parallel_variants:", result)

    def test_simple_quoted_labels_match(self):
        self.helper("write-agent", "alice", input=self.labels(task="'task'", variant='"variant"'))
        self.helper("write-agent", "bob", input=self.labels())
        self.assertIn("possible_overlap:", self.helper("aggregate").stdout)

    def test_incoming_fetch_preserves_divergent_local_notes(self):
        remote = self.root / "remote.git"
        self.git("init", "--bare", "-q", str(remote))
        self.helper("write-message", "Shared base")
        self.git("push", str(remote), "HEAD:refs/heads/main", f"{CANONICAL}:{CANONICAL}")
        peer = self.root / "peer"
        self.git("clone", "-q", "--branch", "main", str(remote), str(peer))
        self.git("fetch", "-q", "origin", f"{CANONICAL}:{CANONICAL}", cwd=peer)
        self.helper("write-message", "--replace", "Remote change", cwd=peer)
        self.git("push", "origin", f"{CANONICAL}:{CANONICAL}", cwd=peer)
        self.helper("write-message", "--replace", "Local change")
        local_tip = self.git("rev-parse", CANONICAL).stdout
        incoming = "refs/notes/am-incoming/origin/agent-memory"
        self.git("fetch", "-q", str(remote), f"{CANONICAL}:{incoming}")
        self.assertEqual(self.git("rev-parse", CANONICAL).stdout, local_tip)
        self.assertEqual(self.helper("read").stdout, "Local change\n")
        self.assertEqual(self.git("notes", f"--ref={incoming}", "show", "HEAD").stdout,
                         "Remote change\n")
        merge = self.git("notes", f"--ref={CANONICAL}", "merge", "-s", "manual", incoming, check=False)
        self.assertNotEqual(merge.returncode, 0)
        self.git("notes", f"--ref={CANONICAL}", "merge", "--abort")
        self.assertEqual(self.helper("read").stdout, "Local change\n")


if __name__ == "__main__":
    unittest.main(verbosity=2)
