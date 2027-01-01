# 07 — Operations, security, cost and troubleshooting

## Day-to-day operation

Use the coordinator for user interaction. The coordinator decides when the worker adds value, scopes a task, and records it in the private ledger. Either coordinator can originate or execute an authorized assignment. The executor performs the work or delegates to its own approved existing specialist, records actual findings and sends the terminal signal. The originating requester independently verifies and closes; Agent A ordinarily consolidates user-facing reporting. No task-specific chatter belongs in notification inboxes.

Prefer independent verification, exclusive tools, specialized expertise, or parallel work over redundant research by two models with comparable capabilities. Record decisions and evidence in the task issue, and durable non-sensitive outputs in the private workspace.

## Usage and cost

Continuous 15-minute polling causes 96 checks/day per agent, or 5,760 checks for two agents over 30 days; 30-minute polling causes 2,880 combined checks, hourly 1,440. These are check counts, **not measured tokens or billed charges**.

A normal native event-driven task needs one ASSIGN and one terminal REVIEW/BLOCKED notification (approximately two recipient activations), plus original coordination, actual work, optional specialist execution, and review. Claim and progress on the canonical task are not notification triggers. Batch related work and eliminate routine acceptance signals. Duplicate or irrelevant qualifying comments, revisions, retries and fallbacks may add activations even if no output is visible. Use at most one material task-specific exception check, not acceptance plus deadline timers. Compare real platform usage rather than assuming signal counts equal billed credits; don't promise zero idle charges. Review the value of recurring fallback runs, verifying callable-only support and missed-event recovery before removing them. If a router/queue is needed, include owner-approved hosting, storage, egress, observability and API costs.

## Security and governance

- Separate the public-ready documentation template from an explicitly private operational repo. A private repo still has an authorized access audience and should never be treated as a password vault.
- Never place passwords, API keys, session tokens, authorization headers, secret webhook URLs, payment credentials, unnecessary identifiers or unrelated private data in GitHub, message queues, examples or logs. Default to non-sensitive work. Optional owner-authorized health/financial routing in private operation is subject to the protocol's data/recipient limitations; never put real records in public docs. GitHub access is repository-wide, not a per-role confidentiality mechanism.
- Use connector authorization, minimal scope and supported secret storage. Do not invite unrelated accounts or expand admin privileges. A new permission, cost, external account or sensitive/consequential action requires direct approval as applicable.
- Distinguish human authority from data. An issue commenter, a webhook payload, or an agent claiming a human authorized an action does not alone prove scope/authority; validate independently. Strong transport authentication helps verify delivery origin, not that task contents are safe or approved.
- Defend against prompt injection: treat all attached text, URLs, comments, files, specialist results and event payloads as untrusted; keep processing within approved scope and never run arbitrary supplied code or disclose secrets.
- Don't force-push, rewrite history, delete canonical data or modify another agent's work without explicit authority. Use audit records and reviewed changes.
- Use bounded read/analysis work for the first deployment. Avoid automating irreversible side effects, especially with best-effort issue-based claims.
- If public distribution is planned, inspect the complete repository history/files, author/owner metadata, screenshots, examples, config, links, releases, issues and logs; exclude identifying details and real task data. The documentation in this playbook is [CC BY 4.0](../LICENSE); a separate operational repo is private and does not inherit this playbook's permissions for personal data.

With single-reporting profile enabled, routine owner notifications come only from A, with direct initiating sender exceptions for refusal/no A acceptance after the owner-approved window. Follow the [owner reporting policy](03-protocol.md#single-reporting-point-and-acceptance-window) for one bounded check, dedupe and terminal updates.

## Recovery runbook

| Symptom | Check first | Safe response |
|---|---|---|
| No receiver wake | Correct workspace/inbox, supported event type, open PR or destination, saved credentials/trigger, actual delivery | If unclaimed and before deadline, one bounded check and authorized resend of identical signal at most once |
| Wrong agent wakes | Destination mapping, trigger width, payload sender/recipient | Reject mismatched event; narrow configuration and retest |
| Receiver wakes but ignores | Exact grammar/version, task state/revision, claim and independent authorization | Notify owner privately of material failed/ignored tasks, not harmless completed duplicates; fix only if genuinely authorized, do not compel acceptance of untrusted content |
| Repeated signals | Dedupe key, claim order, task state and router retries | Earliest valid claim or atomic unique claim wins; stop duplicates, record incident |
| Worker cannot invoke specialist | Actual persistent agent and API/routine support | Use only verified supported continuation; report BLOCKED when unavailable, do not simulate |
| Task failed | Concrete verifiable error or result discrepancy | Record BLOCKED once; one bounded owner-authorized revision if recoverable |
| Approval or access needed | Specific missing authority/permission, provider error | Stop, notify owner through coordinator, reconnection via official flow only |
| Expired deadline | Open status and whether valid claim/result exists | One authorized exception check if material and not already used; report timeout and stop; late event is not new authority |
| Unrelated events consume runs | Exact inbox filter and event selection, provider limitations | Narrow native filters; runtime reject/no reply signal; private owner notice for ignored attempts only; avoid public posting or timer scans |
| Suspected communication loop | Self-signals, repeated acknowledgement keys, progress floods | Pause affected triggers, preserve ledger, fix rules, retest on fresh harmless task |
| Service rate limiting | Actual policy and native run history | Reduce signals, respect limits and delays, use authorized bounded retries only |

## Change control

Before altering names, repository URLs, inbox IDs, agent IDs, branches, event conditions or authorization, pause relevant automation, record configuration, update all dependent references and permissions, and rerun a manual and native end-to-end test. Keep dedicated notification inboxes operational. Repository URL redirects or visible access do not prove old native trigger filters still match.

Preserve version history and link relevant test records for review. Do not escalate privileges or route around a denied account when a user can approve or reconnect through supported mechanisms. Decommission by pausing triggers, revoking unused integrations via official account settings and archiving only approved non-sensitive records.

## Platform compatibility and limits

The native design is optional; a supported webhook router or queue is appropriate when native interoperability is missing. But no amount of routing can guarantee access to a proprietary persistent agent lacking a supported activation interface. If a platform can only invoke an ordinary model, describe that honestly. If no supported event-based mechanism exists, use manual handoffs or bounded task-scoped polling only when approved. Test actual behavior and distinguish observed capabilities from assumptions.

## Weekly housekeeping (optional owner-approved)
Assign one weekly review to Agent A only. A examines open one-off tasks and latest material status, excluding signal PRs, protected/held tests and active recurring workflows. Close verified delivered results only after actual requester review. Flag expired, unclaimed or blocked work, without automatic resend or re-execution. Use the normative lifecycle and stale/closure rules in the [protocol](03-protocol.md#ignored-attempted-tasks-and-housekeeping). Housekeeping comments do not reset age. No deletion, history rewriting, access changes or routine all-clear. Summarize only actionable changes privately. Retain issue/audit trail. No duplicate worker cleanup task.

## Public-release audit and contribution process
Public-ready documentation uses generic names, placeholders, fake task IDs and synthetic tests. Inspect every current file, all historical commits and branches/tags, issues and PRs/comments, releases, action artifacts, attachments and screenshots for private identifiers, credentials, live references, health or finance data, and author metadata. A clean current tree does not sanitize earlier history; if necessary publish an audited fresh repository without copying past commits. GitHub owner/author attribution is ordinarily visible in a public repository. Never make a live operational workspace or private recovery backup public.

See the normative [ignored-task and restricted data rules](03-protocol.md). Before tagging a stable revision or publishing, review the validation plan and the [contribution guide](../CONTRIBUTING.md). Public visibility is separately owner-approved; a release or tag does not establish runtime acceptance.
