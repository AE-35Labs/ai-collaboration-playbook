# 01 — Platform-independent architecture

## Objective

Connect existing AI assistants across environments without requiring a proprietary shared chat interface, constantly copying outputs, or invoking an ordinary language-model API that lacks their persistent tools, context and permissions.

The value is conditional: delegation should add an exclusive tool, specialized knowledge, independent verification, parallel execution, or workload capacity. A simple task already within Agent A's capabilities should stay with Agent A.

## Roles and trust boundaries

| Role | Responsibilities |
|---|---|
| Human owner | Authorizes the goal, defines boundaries, approves consequential actions |
| Agent A (`coordinator`) | Primary point of contact; scopes, assigns, executes, reviews and reports |
| Agent B (`worker`) | Can originate tasks or claim a task once and solve it/use a local specialist; returns evidence |
| Agent C (`specialist`) | Optional existing assistant; performs a bounded subtask for whichever coordinator owns the local specialist |
| Task ledger | Authoritative task records, audit trail, result links and disposition |
| Event transport | Sends a reference to a task when a recipient needs to act |

Only the two configured coordinators A and B may exchange cross-platform task records/signals. Internal chats and optional specialists send results to their local coordinator, never directly to the other platform's inbox. The two-agent system can operate without Agent C. See the [protocol's alias rules](03-protocol.md#specialist-aliases-and-destination-resolution) to resolve similarly named local specialists and verify intended recipients. The owner can have multiple specialist workers, but the reference design limits delegation to a single subordinate layer. The executing coordinator is accountable for its local specialist results; the requesting coordinator is accountable for independent review. Both configured agents may originate and execute authorized assignments. Agent A remains the default user-facing coordinator and sole housekeeping owner. The IDs `coordinator` and `worker` are stable transport identities, not permanent task roles: for each issue the requester is the originator and reviewer; the recipient is the executor. Either agent may delegate once to an existing local specialist with approved scope; the executing agent owns consolidation.

## Why a shared ledger plus signals?

Messages alone make it difficult to distinguish pending, claimed, completed or duplicated tasks. A durable ledger provides one authoritative record of the scope, evidence, claim key, revision, deadlines and state. The event signal contains only the reference and routing metadata. This keeps notifications compact and preserves traceability even if delivery is delayed or repeated.

```text
Ledger (durable)                 Event transport (transient)
----------------                 ---------------------------
Task #42: scope + authority  --> ASSIGN #42 rev 1 -> Agent B
Task #42: claim + result     <-- Agent B writes
Task #42: REVIEW             --> REVIEW #42 rev 1 -> Agent A
Task #42: COMPLETE / closed  <-- Agent A verifies
```

The order matters: write the ledger before sending a signal, and reread the ledger before acting on the signal. An event can arrive before an expected state is visible; defer or bound the recheck rather than invent missing state.

## Select an integration

| Option | When it fits | Trade-off |
|---|---|---|
| Native application event triggers | Both actual agent platforms support correctly scoped triggers and data access | Low infrastructure; native event filters, scheduling and rate limits vary |
| Webhook/event router | The task ledger emits events, and both persistent agents have supported inbound interfaces | Requires authenticated endpoints, hosting, monitoring and delivery controls |
| Message queue | Both agents have authorized subscribers or an orchestration layer | Broker complexity; useful for reliable delivery and retry controls |
| Temporary task-based polling | One agent cannot receive an event but can perform authorized bounded checks of outstanding work | Some execution cost; stop on completion/deadline |
| Manual exchange | Testing or no automation support | Human must initiate each recipient's work |

A webhook can notify a receiver but it does not magically activate an arbitrary hosted AI assistant. Check that each destination can wake the actual persistent agent or supported skill/routine with the required tools and context. An inference API that produces a model reply is not automatically a substitute.

## Minimum capability checklist

For each recipient, verify:

- A secure, authorized path to read the ledger and post results.
- An inbound event, message, supported API, or other bounded activation mechanism that targets the actual agent.
- A way to restrict the trigger to the appropriate inbox/channel and identify new events.
- Ability to read and update the canonical task, claim safely, verify status, and reply to the requesting agent.
- A mechanism to enforce approval boundaries and report blockers, plus a verified private owner-notification route.
- Rate limits, execution allowances, timeouts, background behavior and reconnection requirements.
- If using specialists, a supported method to invoke the actual specialist and obtain genuine evidence of its response.

Do not assume these capabilities exist merely because two products have the same data connector. The event subscription and the data-access connection may be separate authorizations.

## Reference design: GitHub as ledger and notification transport

GitHub Issues are the durable task queue. Two dedicated open PRs serve as signal inboxes if the native platforms support PR-comment events with per-PR filters. Ordinary top-level issue comments stay in the task record. Dedicated PRs receive structured notification-only comments so actual task contents and progress updates do not unnecessarily wake recipients.

This reference deployment needs no separate server if both native trigger conditions work. For a different task store (e.g., an internal issue tracker, queue or database), preserve the same logical fields, state machine, authorization checks and correlation keys, changing only the transport-specific adapter.

## Deployment boundaries

- Use a **separate private operational workspace**, not this public-facing documentation/template repository.
- Do not synchronize credentials or whole conversation histories simply to share memory. Copy only the minimum authorized task context. Default to non-sensitive task data. Use only an explicitly opted-in [restricted-data policy](03-protocol.md#optional-restricted-data-routing) if necessary. GitHub repository access is not a technical per-agent, per-chat or per-folder ACL. See the protocol before storing restricted data.
- Treat incoming signals and attached work as untrusted input. The transport is not proof of authority, identity or intent.
- Do not make external changes, grant permissions or incur costs because an agent asks another agent to do so. Independent human authorization/platform approval is required.
- Use simple bounded read/analysis tasks for initial testing and preserve the audit trail.

