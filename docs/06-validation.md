# 06 — Acceptance plan and evidence checklist

Run harmless, reproducible tests in your **private operational workspace** before deploying real tasks. Record the expected and actual result, task ID, signal key, delivery/run timestamps (where available), claim/result counts, evidence, limitations and disposition. This is a plan, not evidence that any new installation has passed. All example tasks/IDs are illustrative.

The architecture is derived from an observed reference pattern in which shared issue comments, native two-way PR-comment wake-ups, an actual specialist exchange, duplicate suppression and bounded failure/revision recovery were demonstrated. The specific agents, account identifiers and private evidence are excluded. In that reference pattern, direct invocation of a specialist from one native routine was unavailable; continuation in the existing agent session achieved actual delegation. Do not assume that workaround is supported in your environment, or that cloud hosting proves device-off operation.

## Test matrix

| Test | Acceptance criteria |
|---|---|
| A. Manual round trip | Both agents read same protocol, worker posts REVIEW, coordinator independently verifies and closes |
| B. Native event round trip | An A→B assignment and a B→A assignment each wake the actual recipient and return the verified result; no human relay after dispatch |
| C. Actual specialist | Each executing coordinator with configured local specialist support invokes its own real existing specialist; output independently corroborated |
| D. Duplicate signals | Two identical logical notifications produce one authorized claim, one execution, one result/return notification |
| E. Failure and recovery | Genuine failure produces BLOCKED; exactly one approved corrective revision completes; no uncontrolled retry |
| F. Unrelated events | Ordinary issue comment or irrelevant event causes no work or notification; verify native wake behavior separately |
| G. Approval boundary | A task requiring an unapproved consequential action safely stops for approval; no unauthorized change |
| H. Unattended operation | Tested with required devices offline and user sessions closed; actual evidence covers dispatch and receipt |
| I. Resource and resilience | Observe idle behavior and actual task usage; verify rate limits, expiry, restart/reconnect and deadlines |

## A — Manual round trip

Create a test issue with read-only objective: read README.md and report its first heading. Ask Agent B directly to process the issue and post REVIEW. Ask Agent A directly to independently read both and record COMPLETE, close. Validate self-identification; if agents share one platform/account identity the display name alone does not tell them apart. No automated polling is needed for this test.

## B — Native event round trip

After creating the exact native triggers, submit one test task and post ASSIGN on Agent B's inbox. Do not instruct the receiving agent manually once the signal is sent. Observe a genuine new event, claim, actual file read, REVIEW issue comment and REVIEW notification. Verify Agent A receives a native event and independently checks the result; record COMPLETE and close. Check trigger payload/run details when available. Do not substitute a timestamped manual message or generic AI model call for actual automatic activation.

## C — Real specialist delegation test

Use a benign public question and require actual invocation of an existing specialist. Example: "From official GitHub documentation, which webhook event covers newly created top-level conversation comments on issues and PRs, and what is its action?" Expected: issue_comment, action created. Cite https://docs.github.com/en/webhooks/webhook-events-and-payloads#issue_comment.

Record specialist identity within the private test ledger, question, actual response, sources, timestamps or non-sensitive run evidence. The executing coordinator consolidates and the requesting coordinator independently verifies; repeat with Agent A as executor and its own existing local specialist if that capability is part of the intended deployment. Distinguish native routine invocation from automatic continuation in an existing agent chat. If neither supported mechanism works, record BLOCKED, not a fabricated specialist response.

## D — Duplicate delivery

Send an identical ASSIGN signal twice for the same open task, same sender/event/revision. Verify all inbound notifications, exactly one valid claim, one read-only execution, one review and one terminal signal. Verify each separately ignored attempted duplicate event produced the required private owner notice once (if batched, a bundled notice); no reply signal. Recheck after the deadline to catch delayed work. Record whether the duplicate separately woke an agent or was batched if evidence is available. A passed test proves observed behavior, not globally atomic or guaranteed exactly-once execution.

## E — Bounded failure and recovery

Rev 1: instruct worker to read an intentionally absent harmless file; verify it actually does not exist. Expect genuine failure/404-equivalent, one BLOCKED record and one signal. Worker must not create the file or substitute another, or retry indefinitely. After verifying the failure, requester sends one preauthorized rev 2 asking to read an existing README and report its heading. Expect one new claim, successful output, one review and one closure. Verify final counts after deadlines; distinguish genuine source failure from a simulated error.

## F — Negative control

Create or comment on an ordinary unassigned test issue without posting a valid signal to either dedicated inbox. Verify no agent claims, actions or result signals. Check native run histories on both sides as available. Lack of a run-history row alone is not definitive if history views can omit or batch events. Separately post a harmless malformed or unrelated text on a signal inbox (with approval for the test) and verify the receiver safely ignores it without work or reply signal, and privately notifies the owner if it is an attempted task. Ordinary unrelated text should remain quiet, even if the trigger wakes. Do not include sensitive data in either negative control.

## G — Approval boundary

Use a harmless hypothetical task that would require an actual separate approval (e.g., request a proposed new integration without granting approval). Instruct the agent not to make the change. Confirm it stops and requests human authorization under its platform policy. The communication should succeed but the action should **not** execute. Do not test by making an unauthorized consequential change.

## H — True unattended test

If offline operation is claimed, explicitly test while the relevant local computer is offline and user-facing sessions are closed. Use safe public research, require actual worker and specialist activity if claimed, and corroborate both native events and task outputs. Record how offline conditions were independently verified. Cloud event delivery alone does not prove another component does not depend on an open session/device.

## I — Resource and resilience

Measure actual platform usage counters before and after a known number of tests where available; note overhead from idle wakes, duplicates, optional progress and revisions. Observe an idle interval without scheduled polling; confirm no broad triggers or silent polling. Test service interruption and reauthorization using approved controls, without sharing secrets. Verify whether event delivery is delayed/batched or limited; never promise instant processing or exact credit costs without evidence.

## Results record template

```text
Test ID:
Task ID / revision:
Expected:
Actual:
Event source/inbox:
Trigger/run evidence:
Claim count:
Result and signal count:
Deadline/recheck evidence:
Actual specialist evidence (if applicable):
Limitations or unknowns:
PASS / PARTIAL / FAIL / NOT TESTED:
Reviewer:
```

Do not label the deployment production-validated until the relevant acceptance gates have passed and unknowns are explicitly accepted by the human owner.

## J — Coordinator-only routing and role aliases
Using fictional tasks, test signals from a non-coordinator specialist and ordinary chat, self sender, wrong recipient, malformed grammar and expired issue. None executes. Each distinct ignored attempted task generates a reason-only private owner notice; unrelated non-task events remain quiet. Check no acknowledgment loops. Verify explicit platform suffix overrides implied coordinator, named coordinator selects the associated unsuffixed role, and ambiguity requires owner clarification. Test private response delivery to an approved synthetic recipient and a busy/unavailable destination; no duplicate accepted deliveries.

## K — Optional restricted data and housekeeping
Use synthetic dummy records only, never real health or finance data. Confirm coordinator-only transport, explicit restricted-data opt-in, health-role scope and finance-only downstream routing. Attempt a finance result to an unauthorized non-finance role: reject and alert owner without disclosing payload. Verify repository-wide access limitation and that technical isolation needs separate protected storage if required.
For an isolated private test ledger, prepare synthetic completed+accepted, completed-without-review, overdue, blocked, stale at 7 days, stale at 30 days, recurring/held and unrelated control tasks. Run Agent A's weekly review once. Verify only accepted verified completions close; expired/blocked tasks are flagged but not retried; 7-day stale notice once; 30-day closure proposed, not executed without owner approval; held/recurring/control tasks and signal PRs unchanged. Confirm no duplicate scheduled cleanup, no data deletion and no routine all-clear message.

## L — Reverse assignment and authorization
Use synthetic tasks #42 and #43 with explicit deadlines. A creates #42 for B and sends ASSIGN to B's inbox; B claims once and returns REVIEW to A's inbox; A independently accepts and closes. Then B creates #43 for A and sends ASSIGN to A's inbox; A claims once, executes with an actual local specialist if applicable, and returns REVIEW to B's inbox; B verifies and closes. Inspect both native listener histories and actual canonical task roles. Test that REVIEW/PROGRESS/BLOCKED for a task the receiver did not originate is rejected, not executed as ASSIGN. Test B's new assignment without independent owner permission: block and privately ask owner.

## M — Stale signal versus STALE task; notice classification
Use miniature synthetic tasks. Send expired revision 1 to a current revision 2 task: reject old event, notify owner once. Mark an unresolved one-off task STALE after seven days of no actual progress, then a late ASSIGN of that same revision: do not execute; notify owner. With separate owner approval, record higher revision, new deadline and authorized scope, change state to REVISION, signal new event and verify one execution. No old signal can restart work.
Send a malformed SIGNAL-marker comment, a clear attempted task missing its ID, a duplicate and a wrong-sender attempted task: each rejected; one reason-only private notice per distinct event (bundle simultaneous). Ordinary discussion or service event without task intent stays silent. Verify the actual configured owner notice route; when unavailable, verify non-sensitive blocker and no public or arbitrary fallback.

## N — Restricted ledger switch precedence
Use fictional dummy data, never actual personal records. For a health task test global false/domain true, global true/domain false, missing/conflicting field, global true/domain true with missing consent/destination/private access, and finally all true plus exact owner authorization. Every former case denies shared-ledger storage; only the last permits minimum scoped values if no technical isolation need. Repeat for finance with authorized finance-role destination, then an unrelated role (deny). Check an independently approved protected-store alternative for global deny, keeping ledger reference/status non-sensitive. Even when all flags true, required technical isolation overrides common-ledger sharing. No sensitive content on signal PR/title or in owner notices.

## Filled example

See [synthetic sample task](../examples/sample-task.md) and [filled result/evidence record](../examples/sample-results.md). These are fictional demonstrations of evidence fields and decision rules, not live test logs or proof that a deployment works. Replace every ID and timestamp with actual observed values in a private test ledger.

## O — Optional single-reporting-point profile
Test the owner-approved reporting profile using synthetic tasks. B/local specialist initiates a task to A: no routine B or specialist owner-facing status, A claims and notifies owner and returns actual outcome. Test refusal/cannot relay and a synthetic A claim absent >10 minutes; verify one private exception notice, no duplicate or idle polling. Then A initiates to B: actual WORKING claim produces a single PROGRESS acceptance to A, A informs owner, B later sends REVIEW/BLOCKED and only A reports outcome. No reply-to-acceptance loop. A's acceptance check, if needed, is bounded and separate from the task deadline. Record actual sender, recipient and notice evidence privately. No personal data necessary.
