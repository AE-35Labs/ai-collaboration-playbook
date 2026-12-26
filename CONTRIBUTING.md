# Contributing

This is a public documentation playbook, not a hosted connector or live operational workspace. Contributions should make the reference design easier to reproduce without revealing real accounts, credentials, private deployment information or personal records.

## Before opening a change

- Use fictional account/agent names, task IDs, timestamps and payloads. Identify simulated evidence as synthetic; do not post real private logs or screenshots.
- Test any provider-specific instructions on a supported account and distinguish observed current behavior from assumptions. Link primary documentation. State missing capabilities and limitations, especially actual persistent-agent activation and offline operation.
- The normative rules are [protocol](docs/03-protocol.md) and the corresponding deployable [AGENTS.md template](templates/AGENTS.md). Keep examples/prompts/config consistent. Do not fork similar rules into contradictory variants. Security boundaries are mandatory.
- For docs edits, verify internal links and anchors, validate the illustrative YAML, and review the change for identifying details or secrets. Run the local checker from the repo root: `ruby scripts/check-docs.rb` (Ruby 2.6+ with standard-library Psych). See [README](README.md#local-documentation-checks) for its scope and CI conditions. Documentation CI runs automatically on relevant changes while this repository is public. No real account credentials are needed.
- Do not change the operational repository, create accounts/credentials, add third-party workflow access, or publish private content as a consequence of contributing here.

## Pull requests

Open a focused PR describing purpose, changes, test evidence and limits. Include the affected templates if changing protocol semantics. Use the PR template. Maintainers review and merge at their discretion. For a bug, use the documentation issue template. For a possible sensitive-data exposure, report privately to the maintainer using a trusted route; do not paste the material into an issue or PR.

## Licensing

Contributions to this documentation repository are distributed under [CC BY 4.0](LICENSE); contributors should have authority to submit their material under those terms. The public documentation does not license private operational records or credentials.
