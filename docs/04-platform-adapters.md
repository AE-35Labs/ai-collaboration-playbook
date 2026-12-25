# 04 — Platform adapters and alternatives

This design intentionally separates the communication protocol from the mechanism that wakes an agent. The crucial compatibility question is whether a platform can invoke **the intended existing agent** with its authorized tools/context, rather than simply start a general model completion.

## Adapter contract

Each integration needs the equivalent of:

| Capability | Required behavior |
|---|---|
| readTask(taskRef) | Retrieve canonical scope, state, revision, authority and deadline |
| claimTask(taskRef, key) | Record a safe dedupe claim and determine who may proceed |
| writeResult(taskRef, result) | Persist evidence/status before event notification |
| sendSignal(destination, signal) | Deliver a minimal routing reference to recipient |
| receiveEvent(event) | Authenticate/validate event; map it to the recipient's inbox |
| activateAgent(agentId, event) | Wake the actual supported persistent recipient or explicitly configured workflow |
| observeRun(taskRef) | Record actual delivery, processing and outcome evidence when available |

These are conceptual interfaces, not executable functions or promised APIs. A vendor connector may supply some operations but not others.

## Option A — Native triggers (recommended if supported)

1. Choose a task system and create a distinct inbox per agent.
2. Configure each platform's inbound trigger to the exact recipient inbox and new-event type.
3. Confirm data connector permissions separately from trigger authorization.
4. Run the validation prompt on the real recipient and check actual run evidence.
5. Enforce runtime validation and deduplication even if the trigger's native filters are precise.

GitHub reference: Issues for state and PR conversation comments for event triggers. A native trigger may be limited to PR actions rather than ordinary issue comments, so use a dedicated open PR instead of relying on issues to wake the agent directly. Never merge or close signal PRs while in use. 

Examples of products which document event-based task/routine features (optional; neither is required):
- [ChatGPT event-triggered tasks and GitHub activity](https://help.openai.com/en/articles/11145903-connecting-github-to-chatgpt)
- [Grok Bot routine triggers](https://docs.grok.com/grok-bot/routine-triggers)

Treat these as illustrative adapters. For any vendor, verify official docs for supported existing-agent activation, confirm exact saved trigger fields and allowed actions on your account, and run one synthetic event with actual persistent-agent evidence. See the [worked setup](02-github-setup.md#step-5--worked-native-trigger-setup). Check plan/account restrictions, actual configured entity identity, supported events, filter granularity, whether writes are permitted, and execution limits. The existence of a general native feature does not guarantee your particular account can use the exact recipe. A routine's ability to call another agent must likewise be tested separately.

## Option B — Webhook plus event router

Use this only if the source emits events and each destination has a documented, supported inbound interface that invokes the intended agent or workflow. A router alone is insufficient if either endpoint cannot activate its persistent agent.

```text
Task ledger event -> authenticated HTTPS receiver
                    -> validate signature, source, event type
                    -> parse structured SIGNAL, allowlist routes
                    -> dedupe / durable queue
                    -> supported agent activation
                    -> agent updates ledger + returns signal
```

A production router should:

- Use authenticated delivery over TLS, validate the provider signature against the unmodified request body and use constant-time comparison where supported. For GitHub see [validating webhook deliveries](https://docs.github.com/en/webhooks/using-webhooks/validating-webhook-deliveries).
- Check event source/workspace, event type, action, exact inbox, sender/recipient and version. Maintain a fixed mapping of only the two configured coordinator IDs to their inbound destinations; both can originate or execute assignments; do not allow direct inter-agent sends by specialist bots/chats. Verify internal destination aliases, sender direction and task roles per the [protocol](03-protocol.md). Never route to arbitrary URLs or accept instructions from payload text.
- Validate task scope, revision, deadline and authorization independently of the event signature. A valid signature proves origin/integrity under the configured credential; it does not make task content inherently trusted.
- Keep restricted payloads outside any common transport when technical recipient isolation is required; follow the [restricted-data rules](03-protocol.md#optional-restricted-data-routing).
- Store credentials using the host's secret management; never in logs, task records or public source. Use minimum endpoint permissions and rotate/revoke using official account controls.
- Deduplicate event delivery IDs and logical signal keys. Persist them transactionally where practical; retry transient delivery with backoff and limits. Avoid automatic retries of ambiguous non-idempotent actions.
- If a destination is down or rejects access, retain a bounded dead-letter record and notify the human/coordinator through an approved channel. Follow the [ignored-task notice rules](03-protocol.md#ignored-attempted-tasks-and-housekeeping). 
- Separate dispatcher acceptance from completion. HTTP success indicates acceptance by an endpoint, not that the intended agent completed the task. Require an actual authenticated/validated result record.
- Cap payload size, enforce allowed content types, redact sensitive fields, prevent loops, and keep audit logs for authorized recipients. 

Options include a hosted workflow service, serverless endpoint, or self-hosted router, subject to the owner's cost, security and support requirements. No particular router is required. Reference-native design uses none of them.

## Option C — Queue, event bus or internal messaging channel

A private queue with consumer subscriptions can transport the same logical signal. Use explicit coordinator/worker topics or mailboxes, verify publisher identity, constrain subscribers, and set expiry/retry/dead-letter policies. Persist actual task results in the canonical ledger, not just transient messages. If delivery is at-least-once, enforce idempotency. A private email/DM channel may also serve as notification-only transport if the receiving agent can be legitimately activated by that channel; verify sender identity and manage spoofing risk.

## Option D — Temporary task-scoped polling

If an inbound interface is unavailable but an agent can do authorized scheduled checks, prefer no idle poll. Upon a real assignment, schedule a bounded check of a known task ID or dedicated inbox only until result or deadline. Stop and remove the timer after completion, blocker or timeout. Configure appointment frequency to minimize execution cost and observe provider caps.

If there is fundamentally no supported way to wake a receiving agent except direct user interaction, a truly unattended two-way integration is unavailable on that platform. Use a manual handoff or a different supported workflow; don't claim a generic inference API is that actual persistent assistant.

## Interoperability checklist

- [ ] Does the trigger wake the real destination with existing authorized tools?
- [ ] Can it read and write the ledger?
- [ ] Can it filter the correct workspace and recipient inbox?
- [ ] Are events authenticated and duplicate handling designed?
- [ ] Can it stop/pause for human approvals and expire work?
- [ ] Can optional specialist delegation occur via a supported mechanism?
- [ ] Are retries bounded and resource usage observable?
- [ ] Is the private deployment separate from this documentation template?
- [ ] Have both assignment directions, private ignored-task notices and restricted-data gates been verified on actual agents?
- [ ] Is any owner-approved periodic housekeeping centralized on Agent A, not duplicated?
