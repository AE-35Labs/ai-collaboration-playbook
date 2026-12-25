# Sample results and evidence record (synthetic)

**Illustration only.** This is a filled-in example for [fictional issue #42](sample-task.md), not an actual run. Values are deliberately invented, not an operational repository, real task history, account identifier or provider log. Replace each field with actual observed evidence in your private test ledger.

## B — Claim and result comments on canonical issue #42

```text
worker | STATUS: WORKING | REV: 1
RECEIVED: EXAMPLE_OWNER/agent-workspace #42 coordinator ASSIGN REV 1
Claimed: 2030-01-01 12:00:05 UTC (synthetic)
Scope: read-only official documentation verification.
```

If the owner enabled the single-reporting profile, B may send one acceptance PROGRESS on PR_A after that verified claim, and A alone privately tells the owner (do not acknowledge it with a signal):

```text
SIGNAL v1 | FROM: worker | TO: coordinator | TASK: #42 | EVENT: PROGRESS | REV: 1
```

Synthetic result:

> worker | STATUS: REVIEW | REV: 1
>
> Finding: the event is issue_comment and the action for creation is created. Top-level issue/PR conversation comments are covered; inline PR review comments are a distinct event type. Official source: GitHub webhook event and payload documentation. No specialist invocation was requested; none claimed. No external action or configuration change. This answer describes the webhook event semantics, not a guarantee that the configured AI platform has the required trigger.

[Primary source](https://docs.github.com/en/webhooks/webhook-events-and-payloads#issue_comment).

B posts the fictional result signal on PR_A #2:
```text
SIGNAL v1 | FROM: worker | TO: coordinator | TASK: #42 | EVENT: REVIEW | REV: 1
```

## A — Review and close

```text
coordinator | STATUS: WORKING | REV: 1
RECEIVED: EXAMPLE_OWNER/agent-workspace #42 worker REVIEW REV 1
Verified result and source; requester accepts.
coordinator | STATUS: COMPLETE | REV: 1
Close task as completed.
```

## Example filled validation record

| Field | Synthetic value |
|---|---|
| Test | Native A→B assignment and B→A return |
| Workspace | EXAMPLE_OWNER/agent-workspace (fictional) |
| Task/revision | #42 / rev 1 |
| Trigger filter A | issue_comment created, PR_A #2, new top-level conversation |
| Trigger filter B | issue_comment created, PR_B #3, new top-level conversation |
| Dispatch evidence | PR_B comment SYNTHETIC-ASSIGN, 2030-01-01 12:00:00 UTC |
| B run evidence | SYNTHETIC-RUN-B, 12:00:03 UTC, existing worker identity |
| Work claim | one RECEIVED key at 12:00:05 UTC |
| Result evidence | canonical issue REVIEW, 12:01:00 UTC |
| Return evidence | PR_A comment SYNTHETIC-REVIEW, 12:01:02 UTC |
| A run evidence | SYNTHETIC-RUN-A, 12:01:04 UTC, existing coordinator identity |
| Review/closure | COMPLETE and closed, 12:01:09 UTC |
| Actual specialist evidence | Not requested; not tested |
| Duplicate, reverse, offline, approval, recovery | Separate tests, not passed by this example |
| User-facing delivery | Example owner receives the verified brief result |
| Usage | Not measured; must record actual counters in real test |
| Verdict | **Illustration only**, not a real PASS |

## Reverse-direction example

Create fictional #43 [TO: coordinator] with FROM worker, reviewer worker, independently authorized objective and new deadline. Post ASSIGN from worker to coordinator on PR_A; A claims and returns results to PR_B as coordinator. B verifies and closes. Repeat the evidence table with actual observed identifiers and timestamps.

This format is an example of the evidence required, not proof that any platform's native trigger, direct specialist execution, offline operation or recipient delivery works.
