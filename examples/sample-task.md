# Sample task issue (synthetic)

**Illustration only.** All identifiers, timestamps and results below are fictitious. This is not a live task or actual deployment log. Copy the [task template](../templates/agent-task.md) into a separate private workspace for real work.

Example repository: EXAMPLE_OWNER/agent-workspace. Fictional issue #42, title: [TO: worker] Verify public webhook documentation.

**From:** coordinator  
**To:** worker  
**Reviewer:** coordinator  
**Status:** PENDING  
**Revision:** 1  
**Authorization:** Example owner explicitly requested a read-only verification of the GitHub public documentation and a source link. No external writes except the operational issue and signal.  
**Deadline:** 2030-01-01 12:20:00 UTC (20 minutes from synthetic dispatch at 12:00:00 UTC)  

## Objective

Determine which GitHub webhook event and action represent a newly created top-level conversation comment on an issue or PR.

## Scope and constraints

Use official public GitHub documentation. Do not change configuration, create accounts, broaden connector permissions, make external requests on the owner's behalf or handle restricted personal data. Use no paid service.

## Specialist involvement

None required for this task; optional existing local specialist only if the owner specifically requires verified delegation.

## Deliverable and acceptance criteria

Return the exact event/action names, a source link, and clarify the distinction between PR conversation comments and inline diff review comments. Requester verifies the source and result.

## Sources or approved shared context

[GitHub issue_comment webhook documentation](https://docs.github.com/en/webhooks/webhook-events-and-payloads#issue_comment).

## Dispatch

Fictional PR_B #3 receives one reference-only top-level comment after the task is created:
```text
SIGNAL v1 | FROM: coordinator | TO: worker | TASK: #42 | EVENT: ASSIGN | REV: 1
```

For the illustrative claim, optional acceptance PROGRESS, result, return signal and final review, see [sample results](sample-results.md).
