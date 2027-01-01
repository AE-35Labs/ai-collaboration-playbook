# 02 — Reproduce the GitHub-based implementation

GitHub is one example ledger and notification transport. You need two existing persistent agents, not two generic model/API endpoints. Before starting, use the [capability checklist](01-architecture.md#minimum-capability-checklist). If the exact native triggers are unavailable, stop at the manual test and choose an approved [alternative adapter](04-platform-adapters.md). This is a reproducible configuration recipe, not executable infrastructure.

## Step 1 — Create a private operational workspace

Sign into GitHub using the supported secure flow. Create a new private repo under an account or organization you control; initialize README and enable Issues. This guide uses fictional `EXAMPLE_OWNER/agent-workspace` as a placeholder. Replace it with the actual private repo. Keep the documentation repo separate and never use this public-ready guide as a live inbox.

Copy these files from the playbook into the operational repository:

```text
agent-workspace/
  README.md
  AGENTS.md                            # customize templates/AGENTS.md
  .github/ISSUE_TEMPLATE/agent-task.md  # copy templates/agent-task.md
  shared/README.md
  projects/README.md
  reports/coordinator/README.md
  reports/worker/README.md
```

- `shared/`: approved reference material common to both agents.
- `projects/`: project-scoped approved context; folders do not grant access isolation.
- `reports/coordinator/` and `reports/worker/`: durable dated findings and evidence for each role.
- Issues: canonical task ledger and status. Dedicated PRs only carry signal references.

Create a short README for each directory. Put actual names, roles, repo, inbox placeholders, default branch, private owner-notice route and deadlines in AGENTS.md. Use [config.example.yaml](../templates/config.example.yaml) as an illustrative checklist, not executable config. Keep restricted data off by default. See the [protocol](03-protocol.md) for authority and optional restricted-data gates.

## Step 2 — Authorize and verify each agent

For each existing persistent agent:
1. Connect GitHub through that platform's official settings, authorize only the intended operational repo when selective access is available.
2. Verify the actual agent can read README and AGENTS.md.
3. Verify it can create/update an issue, create a top-level PR conversation comment, and close a reviewed issue. Exercise writes only in the private test workspace. A read-only connector is insufficient; use an officially supported write interface if necessary, with owner approval.
4. Check whether event activation uses separate provider authorization. Review scope; do not create or broaden credentials to bypass a limitation.
5. Confirm both agents can privately notify owner of a rejected attempt or blocker. Do not confuse a shared GitHub identity with proof of agent authorship.

Manual test: create a harmless issue titled [TO: worker] Manual round-trip using the template. Ask B to read README and report the first heading in a REVIEW comment. Ask A to independently verify, record COMPLETE, and close. Repeat with B as requester if both originate work. Success here proves the ledger, not event activation.

**Preflight evidence:** record for each agent its actual persistent identity (private notes only), read/write test, exact connector scope, event support, owner notice route and known rate limits. If unavailable, report the exact blocker before enabling the automation.

## Step 3 — Create notification-only inbox PRs

Create two separate branches from main. Add one harmless Markdown file to each branch, with a distinct name so they differ from main; commit and open each PR into main. Example numbers will differ in your deployment.

| Inbox recipient | Branch | Base | Fictional PR |
|---|---|---|---|
| coordinator (A) | signals/coordinator | main | #2 (PR_A) |
| worker (B) | signals/worker | main | #3 (PR_B) |

Suggested titles `[SIGNAL: coordinator] Inbound events — do not merge` and `[SIGNAL: worker] Inbound events — do not merge`. Description: "Notification-only. Post structured SIGNAL v1 references to authorized tasks. Keep open; do not merge, close, or store task contents here."

Record actual PR numbers in both agent prompts and operational config. Use [GitHub issue_comment](https://docs.github.com/en/webhooks/webhook-events-and-payloads#issue_comment) as the event reference. It covers top-level conversation comments and action created; inline review comments are different. Native UI labels vary.

## Step 4 — Configure listener rules and optional policies

Before enabling either native listener:
- Set exact allowed other-coordinator identity, task repository, recipient-specific inbox, new-comment event, and matching action.
- Copy [Agent A/B prompts](05-agent-prompts.md) and customize placeholders. Inspect current AGENTS.md on every run.
- Verify both can originate and execute assignments; only these two identities may send cross-platform tasks. If owner selects [single reporting profile](03-protocol.md#single-reporting-point-and-acceptance-window), test the private notification chain, issue-only acceptance, one terminal result, and at most one material exception check. Configure platform-qualified local alias mappings and private owner notification. Full rules in [protocol](03-protocol.md).
- Leave restricted data disabled unless the owner independently authorizes the scope and destinations; health and finance values must satisfy global and domain gates. If actual role-only isolation is required, use approved protected storage outside the shared ledger. Never enable access based only on a task request.
- Optional housekeeping is a single Agent A task (see step 8). A specialist or another chat may deliver input to its local coordinator only. Verify that interface rather than assume a third bot can send an inbox signal.

## Step 5 — Worked native trigger setup

The reference deployment uses two persistent agents and their native GitHub PR-comment events. Choose the analogous feature on your own platform. Values below are synthetic; don't copy PR numbers unless you just verified them.

| Saved field | Agent A (coordinator) | Agent B (worker) |
|---|---|---|
| Agent target | Existing persistent Agent A | Existing persistent Agent B |
| Repository | EXAMPLE_OWNER/agent-workspace | Same authorized private repository |
| Trigger type | GitHub new PR conversation comment | GitHub new PR conversation comment |
| Event/action semantics | issue_comment / created | issue_comment / created |
| Restriction | exact PR_A, example #2 | exact PR_B, example #3 |
| Runtime sender filter | worker only, TO coordinator | coordinator only, TO worker |
| Schedule/timer | none; event only | none; event only |
| Prompt | Agent A inbound plus current AGENTS.md | Agent B inbound plus current AGENTS.md |
| Owner notice | verified private destination | verified private destination |

**Illustrative provider pairing (not required):**

- **ChatGPT / supported persistent assistant:** Connect GitHub via the approved Plugins settings. On an eligible account, use the supported event-task creation surface (web or supported mobile if desktop can't edit trigger conditions). Ask the existing assistant to create an event task for newly posted top-level comments on the exact inbox PR in the authorized private github.com repo. Open the saved task and inspect Trigger, Condition and Prompt for the intended repo/PR, comment event, specific recipient and no polling schedule. If available GitHub plugin is read-only, verify a supported write interface first. See [GitHub connection guidance](https://help.openai.com/en/articles/11145903-connecting-github-to-chatgpt), [agentic tools](https://help.openai.com/en/articles/20001275-agentic-tools-in-chatgpt), and [tasks](https://help.openai.com/en/articles/10291617-scheduled-tasks-in-chatgpt).
- **Grok Bot / supported persistent bot:** In the actual existing bot conversation, ask it to set up a routine triggered by a newly posted conversation comment on its exact inbox PR. Inspect the saved routine's event condition (When to run/Schedule). The event-trigger GitHub connection may be separate from ordinary bot read/write access; approve only the scoped existing repo. See [routine triggers](https://docs.grok.com/grok-bot/routine-triggers) and [skills and routines](https://docs.grok.com/grok-bot/skills-routines-and-automations).
- These are illustrative adapters, not requirements or guarantees. Product screens, eligible accounts and features change. For any other platform, find its official supported existing-agent activation interface, verify exact inbox filter, read/write scope, real trigger run evidence and supported return route. Don't start a generic inference API session and call it an existing-agent wake. No exact native match? Use an approved alternative in the adapter guide or manual handoff.

**Verification:** open each saved trigger after enabling, compare all fields in the table, check integration permission and event-only scheduling, then observe a synthetic event. A saved screen alone cannot prove a run or actual agent identity. If a trigger can wake on other comments within the same PR, semantic runtime validation must reject nonmatching tasks; the protocol defines ignored-task owner notices. Stop if exact scoped access or actual persistent activation cannot be established.

## Step 6 — Dispatch a harmless assignment

Create fictional task #42 titled [TO: worker] Verify public documentation fact. Populate authorization, source, scope, deadline in UTC, revision, expected output, and requester/reviewer. See the [filled sample issue](../examples/sample-task.md). Use actual issue number from your new repository.

Agent A posts this exact one-line comment on the **worker** PR_B:

```text
SIGNAL v1 | FROM: coordinator | TO: worker | TASK: #42 | EVENT: ASSIGN | REV: 1
```

B validates trusted event metadata and canonical issue, claims once, independently performs the task, records REVIEW with evidence, and sends to the **coordinator** PR_A:

```text
SIGNAL v1 | FROM: worker | TO: coordinator | TASK: #42 | EVENT: REVIEW | REV: 1
```

A verifies received native event, canonical outcome and evidence, then records COMPLETE and closes only when accepted. If blocked, record and signal once. For exact dedupe, expiry, approval and retry rules use the [protocol](03-protocol.md).

## Step 7 — Acceptance in both directions

Test the reverse direction with task #43 titled [TO: coordinator], FROM worker, TO coordinator, requester/reviewer worker, independently established authorization, revision 1 and fresh deadline. B posts ASSIGN on PR_A:

```text
SIGNAL v1 | FROM: worker | TO: coordinator | TASK: #43 | EVENT: ASSIGN | REV: 1
```

A claims and executes, records REVIEW and signals PR_B:

```text
SIGNAL v1 | FROM: coordinator | TO: worker | TASK: #43 | EVENT: REVIEW | REV: 1
```

B verifies and completes the issue. Both directions require actual persistent-agent wake-ups, not simply a successful comment post or access to model API.

For each test, capture the actual signal ID/time, saved trigger filter, actual provider run event/time and recipient identity, exact claim/evidence, result/terminal signal and requester closure. See the [synthetic filled result and evidence record](../examples/sample-results.md). Do not publish actual private logs; examples show what fields evidence should have.

Run the [full validation plan](06-validation.md), including actual specialist invocation on each relevant platform, wrong sender and ignored notices, duplicates, stale state, bounded failure and recovery, negative events, true offline operation, approval and data routing. A routine-only invocation may lack a local specialist capability; verify real continuation where available and report BLOCKED otherwise. Do not count unknown tests as passed.

## Step 8 — Maintain and deploy

Only enable production when required acceptance gates pass for your actual deployment. No idle poll; native events, bounded task-specific fallback only. If approved, configure one weekly issue housekeeping review owned by Agent A, independent of the event tasks. Follow [operations](07-operations.md) and [protocol](03-protocol.md) for stale issues, closure, ignored notices and recovery. Do not run duplicate cleanup on Agent B.

For each real recurring handoff, require the originating coordinator to signal the other coordinator; do not assume a local specialist can activate an agent without a supported invocation route. After repo rename or changes to agent IDs/inbox numbers, pause relevant subscriptions as appropriate, update both prompts and trigger filters, verify permissions, and repeat a synthetic round trip. Redirects alone do not verify native trigger bindings.
