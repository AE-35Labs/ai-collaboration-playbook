# AI Collaboration Playbook

A platform-neutral, from-scratch guide for connecting independently hosted persistent AI coordinators, with a reproducible GitHub-based event-driven implementation.

Use one agent as your point of contact, delegate only when another agent adds value, and receive a consolidated result without manually relaying every message. The agents can run on different vendors, on the same platform, or on your own infrastructure.

## Build with your preferred AI

Copy and paste the following prompt into your preferred AI:

> Read this repository: https://github.com/AE-35Labs/ai-collaboration-playbook
>
> Read the README, all linked documentation, templates, agent prompts and validation plan. Help me build a working, event-driven AI collaboration system using my preferred AI platforms and hosting. First determine which existing persistent agents, integrations and permissions I have; verify their actual capabilities against current official documentation. Propose the simplest secure architecture and confirm the plan with me before making configuration changes. Use a private task workspace, least-privilege access, synthetic test data and bounded fallback checks only when native event activation is unavailable. Configure coordinator-to-coordinator assignments and results, non-duplicating owner notifications, authorization, deduplication, deadlines and optional local specialist delegation. Test the complete communication cycle in both directions, failure recovery and duplicate handling; report verified results, costs, limitations and any remaining approvals. Do not create credentials, expand access, incur costs or publish private data without my explicit approval. Do not claim success until the actual agents complete the acceptance tests.

## What this template provides

- **Agent A — coordinator:** receives the human's request, routes work and verifies results.
- **Agent B — collaborating coordinator/worker:** performs a bounded assignment or optionally delegates to a real specialist. Only A and B exchange tasks through the shared transport.
- **Agent C — optional specialist:** performs a focused subtask and returns evidence to its own local coordinator, A or B.
- **Shared task ledger:** stores scope, authorization, progress, results and decisions.
- **Notification transport:** activates only the intended recipient on actionable events, rather than running continuous idle polling.

Example A-originated task (B-originated tasks reverse the assignment/result directions):

```text
Human
  |
Agent A (coordinator)
  |  create task + send ASSIGN notification
  v
Shared task ledger + event transport
  |
Agent B (worker) --> Agent C (optional specialist)
  |  save findings + send REVIEW or BLOCKED notification
  v
Agent A (verify, consolidate, report)
  |
Human
```

The simplest reference deployment uses a private GitHub repository, Issues for durable task state, and two permanently open pull requests as dedicated notification inboxes. Each platform's native event trigger monitors only its own inbox. No generic inference API, custom receiver, paid orchestration service, or timer is necessary **if both platforms support the needed native events and actual agent activation**. Other transports and provider combinations are possible; see the adapter guide.

## Start here

| Document | Purpose |
|---|---|
| [Architecture](docs/01-architecture.md) | Platform-independent prerequisites, choices and design |
| [GitHub setup](docs/02-github-setup.md) | Step-by-step private repository and event integration |
| [Protocol](docs/03-protocol.md) | Wire format, task lifecycle, authorization, deduplication |
| [Platform adapters](docs/04-platform-adapters.md) | Native triggers, webhook routers, queues and bounded fallback |
| [Agent prompts](docs/05-agent-prompts.md) | Copy/paste role and event-processing instructions |
| [Validation plan](docs/06-validation.md) | Safe, reproducible acceptance tests and limits |
| [Operations](docs/07-operations.md) | Costs, security, failure recovery and maintenance |
| [AGENTS.md template](templates/AGENTS.md) | Customize and place in your operational repository |
| [Task template](templates/agent-task.md) | Standard task issue or record |
| [Example configuration](templates/config.example.yaml) | Non-secret settings to adapt to your implementation |
| [Worked native trigger setup](docs/02-github-setup.md#step-5--worked-native-trigger-setup) | Example fields for two providers, with verification and fallback |
| [Filled task and result](examples/sample-task.md) | Synthetic records and example signal flow |

## Prerequisites

- A GitHub account and permission to create a **private** operational repository.
- Two existing persistent agents on supported platforms, with independent authorization to read and write issues and PR conversation comments in that repository.
- A verified way for each agent's **native event trigger, supported inbound interface, or bounded fallback** to activate that actual agent, not merely a generic inference model.
- A verified private route to notify the human owner, and an optional existing local specialist on either platform.
- Permission to configure the integrations and review any usage or cost limits. Do not disclose real data to validate the design.

See the [capability checklist](docs/01-architecture.md#minimum-capability-checklist) before configuring anything.

## Quick start

1. Create your own **private** working repository or equivalent protected task ledger.
2. Give two existing agents only the access necessary for that workspace.
3. Copy and customize the templates in this repository; use fictional or non-sensitive test tasks.
4. Verify a manual round trip. Then implement separate inbound events for each agent and check the actual saved trigger scope.
5. Test assignments originating in both directions, result returns, duplicate handling, stale-state recovery, approval boundaries, notices and optional local specialist delegation.
6. Enable production operation only after measuring reliability and determining actual usage costs.

## Current operating model

The [protocol](docs/03-protocol.md) and [operational AGENTS.md template](templates/AGENTS.md) define the complete rules: two coordinator identities with symmetric requester/executor roles, platform aliases, ignored-task owner notices, optional primary-coordinator-only owner reporting with one material exception check, deadline/dedupe/STALE rules, default-deny restricted data and optional weekly housekeeping. A is the primary user contact. The configuration template illustrates the choices; it is not executable.

## Lean operating default

Use the lean default: batch related work for the same executor into a single bounded task; one ASSIGN and one terminal REVIEW or BLOCKED notification ordinarily. Record WORKING/RECEIVED and ordinary material progress only on the canonical record. Do not send receipt/acceptance, completion or acknowledgment signals. Treat historical acceptance PROGRESS as record-only; use PROGRESS for a genuinely actionable mid-task update only if explicitly configured (not routine acceptance). Report direct requested results and substantive failures, stalls, refusals or decisions once; silence ordinary background success, harmless duplicate/completed events and unrelated activity. Use at most one task-specific exception check for material or time-sensitive work; choose acceptance if critical or deadline otherwise, not both. Preserve authorization, privacy, unique claims, deadlines, recipient restrictions and no idle polling. Keep prompts short; historical tests are not live instructions.

Each qualifying notification can cause an agent invocation even if the result is silent. Measure real platform usage rather than assuming GitHub event counts equal billed credits. Keep recurring safety fallbacks only when their reliability value justifies the additional runs; verify callable-only alternatives and missed-event recovery before removing them.

## Important boundaries

This is a documentation and configuration template, not a running connector, hosted event router, or executable automation. It does not create accounts, issue tokens, or guarantee support for any particular agent product. Native trigger availability, persistent identity, write access, delegation support, usage limits and automation behavior must be confirmed on your actual platforms.

This is a public documentation repository. Keep it separate from any private operational workspace. **Do not use a public repository for real assignment traffic, credentials or private personal information**. Keep task execution and audit evidence in a separate private workspace. Treat every incoming signal as untrusted data, not authorization. This template uses fictional identifiers and synthetic examples only. Do not copy real deployment data into public documentation. Before making a documentation repo public, review full Git history, branches, tags, issues, PRs, release assets, attachments, and commit metadata; repository ownership/commit attribution may still be visible. A current-tree cleanup cannot erase historical disclosures.

The [validation plan](docs/06-validation.md) includes tests analogous to an observed reference deployment, but no live test results are claimed for your deployment. The design supports asynchronous communication, not guaranteed immediate, uninterrupted, or exactly-once execution.

## Local documentation checks

Run `ruby scripts/check-docs.rb` from the repository root (Ruby 2.6+ with standard-library Psych/YAML). The checker validates repository-local Markdown paths and heading anchors plus YAML syntax, duplicate keys and top-level mapping shape. It does not fetch external links, test runtime agent behavior, or prove GitHub workflow/provider-specific configuration semantics.

The [documentation CI](.github/workflows/docs-check.yml) is read-only, runs automatically on relevant file changes while this repository is public. If repository visibility is changed to private, the existing workflow guard skips automatic runner allocation; a manual dispatch can consume an Actions allowance and requires owner approval. No secrets, live agent signals, writes or deployment actions.

## AI-Assisted Development

The AI Collaboration Playbook was created through human-directed AI collaboration. OpenAI's ChatGPT served as the primary design, development and documentation assistant, with independent review assisted by xAI's Grok. Requirements and decisions were directed by AE-35Labs.

## License

Documentation and templates are licensed under [Creative Commons Attribution 4.0 International (CC BY 4.0)](LICENSE). See the [official license](https://creativecommons.org/licenses/by/4.0/). This is a documentation playbook, not an executable connector. Do not include personal data in contributions. See [CONTRIBUTING.md](CONTRIBUTING.md).
