---
name: Agent task
about: Request bounded work from a connected AI agent
title: "[TO: worker] "
---

**From:** coordinator / worker  
**To:** configured coordinator or worker ID  
**Reviewer:** originating/requesting coordinator (either Agent A or Agent B); executor is the recipient  
**Status:** PENDING  
**Revision:** 1  
**Authorization:** specific independently verifiable user-approved objective and scope  
**Deadline:** explicit UTC timestamp (or defined interval after assignment)  

## Objective

## Scope and constraints

## Specialist involvement
Name an existing authorized specialist under the executing coordinator's platform (A or B) using the qualified alias, define one bounded subtask, and identify verified downstream destination; otherwise state none. No direct specialist signal.

## Deliverable and acceptance criteria

## Sources or approved shared context

## Approval boundaries
Only the authorized task; default non-sensitive. If owner explicitly enables restricted data, specify classification, global ledger flag + matching domain flag, minimal data scope, and approved exact recipients; finance only designated finance specialists downstream. Global deny wins and missing/conflicting settings deny. STALE tasks require fresh owner authorization, higher revision and new deadline, not replay. No secrets/credentials or unrelated data. No external actions, costs, access expansion or system/account changes without independent approval as required. Notify owner privately on every ignored attempted task.

## Result
Claim on canonical ledger with RECEIVED key and STATUS: WORKING before acting; reread claims. Post result with agent ID, matching revision, STATUS: REVIEW or BLOCKED/APPROVAL REQUIRED, evidence, verified sources, uncertainties, actual specialist evidence if applicable, and durable file links. Signal requester exactly once for actionable result or blocker; leave open for requester to verify and close. Never signal receipt or your own inbox.
