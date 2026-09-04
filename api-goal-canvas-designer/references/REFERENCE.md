# API Goal Canvas: Boundary Examples

These examples apply the rules in `../SKILL.md`. Their source statements are
hypothetical specifications supplied with each example. `[source-confirmed]`
means faithful to that specification, not tested in a running service.

## Single GET, Existing Store, Terminal UI

**Request:** Map the existing order lookup flow only.

**Source S1:** The customer app sends an order ID to `GET /orders/{id}`. The API
uses the existing request identity, checks access to that order, reads the
existing order store, and returns order details for display. An inaccessible
order is not disclosed. The stated purpose is to let the customer inspect the
order's current state. Order creation and the UI's subsequent actions are
outside this mapping.

**Scope:** One order lookup, from client request through response usage.
**Status:** `FINAL_COMPLETE` for the supplied flow specification.

All cells in the following row are `[source-confirmed: S1]`.

| Whos | Whats | Hows | Inputs (source) | Outputs (usage) | Goals |
|---|---|---|---|---|---|
| Customer app; order API | Retrieve the customer's order details | Check order access, read the existing store, return permitted details; do not disclose inaccessible orders | Order ID (app request); request identity (existing request context); order state (existing order store) | Order details (customer UI display); inaccessible-order result (caller) | Let the customer inspect the order's current state |

The store is a named boundary source, and the UI is a terminal consumer. No
order-creation row or UI-rendering row is needed. App and service participation
does not by itself require duplicate rows for the same lookup. The source does
not specify an inaccessible-order status code, so do not invent one; that detail
would become an open item if the request were to design the response contract.

## DELETE with a 204 Response

**Request:** Map the successful deletion path described below.

**Source S2:** An authorized user deletes one saved draft by identifier, with
no request body. The API uses the request identity to check ownership in the
existing draft store, removes the draft, and returns `204 No Content` after
removal completes. Subsequent reads no longer return the draft. The client
removes the draft from its list. The stated goal is to remove an unwanted saved
draft. Behavior for an already missing draft is not specified.

**Scope:** The described successful deletion path, not the full deletion
contract.
**Status:** `FINAL_COMPLETE` for this path; retry behavior remains unspecified.

All cells in the following row are `[source-confirmed: S2]`.

| Whos | Whats | Hows | Inputs (source) | Outputs (usage) | Goals |
|---|---|---|---|---|---|
| Authorized user through the client; draft API | Delete one saved draft | Check ownership, remove the draft, acknowledge completed removal | Draft ID (client); identity (request context); ownership and draft state (existing store); request body: none | Removed draft state (subsequent reads); 204 with no body (client removes list entry) | Remove an unwanted saved draft |

No response body does not mean no output: the state transition and response
status have clear uses. `[unknown]` handling for a missing draft must be retained
if designing retry or full-contract behavior. Do not infer hard deletion of all
backups, idempotency behavior, or retention policy from this source.

## 202 Acceptance and Eventual Completion

**Request:** Map submission, processing, and result retrieval for an export.

**Source S3:** A user requests an export using selected filters. The API creates
a queued job and responds with `202 Accepted`, a job ID, and a status URL. A
worker generates a file; it records `succeeded` with a file reference or `failed`
with an error category. The client polls the status URL and uses the successful
file reference to offer a download, or shows the failure. The stated goal is to
let the user obtain the requested export.

**Scope:** Export request through terminal result retrieval, as specified.
**Status:** `FINAL_COMPLETE` for this flow model; runtime operation is untested.

All cells below are `[source-confirmed: S3]`. The named API, job state, and worker
are roles and state described by S3, not proposals for new deployable services.

| Whos | Whats | Hows | Inputs (source) | Outputs (usage) | Goals |
|---|---|---|---|---|---|
| User through the client; export API | Submit an export request | Create a queued job and acknowledge acceptance | Filters (client request) | Queued job (worker); 202, job ID and status URL (client tracks progress) | Start and track the requested export |
| Export worker | Produce the export | Generate the file; record success with a file reference or failure with an error category | Export job and filters (submission flow) | File and terminal job result (status retrieval) | Produce the requested export or expose failure |
| Client; status API | Retrieve progress or terminal result | Poll the status URL; offer the file on success or show failure | Status URL (submission response); current job state (job processing) | Status or failure (user display); successful file reference (download) | Let the user obtain the export or understand that it failed |

The first row's 202 is acceptance only. It does not establish that the worker
ran, a file exists, or the user received it. Independent processing and result
retrieval justify separate rows even though all contribute to one user goal.
If S3 described only 202 acceptance and omitted how a result becomes available,
the requested end-to-end canvas would be `INCOMPLETE`, with the terminal result
path `[unknown]`. Do not fabricate a polling API, callback, or queue technology.

S3 does not specify permissions, retry ownership, retention, or download expiry.
Keep those unknown if they become relevant to a security, reliability, or full
API design review; this flow canvas alone cannot certify those properties.

## Merge and Split Judgments

| Situation | Useful judgment |
|---|---|
| Validation, DTO conversion, store lookup, response formatting inside one request | Keep these in `Hows` unless a distinct responsibility or contract matters to the requested model. |
| A payment request returns before an independently retried settlement | Keep acceptance and settlement distinct; shared actors and goals do not erase lifecycle or retry boundaries. |
| A human approves a request before an external side effect | Preserve the approval boundary when established by the source. Do not add a reviewer merely because approval is imaginable. |
| A partner supplies reference data already available to the modeled service | Name the partner/store as the input source; model ingestion separately only if it is in scope. |
| A health query and a user profile query serve independent declared goals | They may be valid disconnected flows; do not label either an orphan solely for lacking a cross-link. |
| A database table appears without a task, source, use, or reason to be included | Investigate its relevance; flag an orphan if no legitimate relationship within scope can be established. |

## Handling Incomplete Evidence

For a source that says only “operators manage exports,” avoid expanding it into
view, cancel, approve, retry, and audit as established requirements. A useful
first row may retain the task while marking its operations `[unknown]`.
Proposing “view export status” is `[proposed]`; concluding an operator probably
consumes status from other supplied evidence is `[inferred]` with that evidence
named. Neither is `[source-confirmed]` until supported by an identified source
or explicitly adopted design decision.

Apply completion status to the consequence of the uncertainty. If the unknown
prevents describing the requested main task, use `INCOMPLETE`. If a coherent
candidate flow is available but relies on an unadopted important proposal, use
`DRAFT_COMPLETE`. A formatting choice or an unrelated out-of-scope uncertainty
need not block `FINAL_COMPLETE`.
