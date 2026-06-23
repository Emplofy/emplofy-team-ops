---
name: emplofy-qa-pass
description: Create focused Emplofy QA checklists for product changes across web, Chrome extension, backend/API, AI resume parsing, alignment scoring, and auth/session flows. Use when asked to test a change, prepare acceptance testing, verify a PR, plan release QA, or translate product requirements into manual checks.
---

# Emplofy QA Pass

## Overview

Use this skill to turn a product change, Jira ticket, PR, or design update into a focused QA pass. Keep checks practical and proportional to risk.

Read `references/qa-surfaces.md` when the change touches multiple Emplofy surfaces.

## Workflow

1. Identify the change and its intended behavior.
2. Identify affected surfaces:
   - web app
   - Chrome extension popup
   - Chrome extension sidepanel/content script
   - backend/API
   - AI/LLM resume parsing or alignment
   - auth/session
3. Create main-path checks first.
4. Add edge cases and regression checks only where risk justifies them.
5. Include data/setup requirements.
6. Mark which checks are developer-owned and which are product/team QA.

## Output Format

```md
QA Goal:

Setup:
- Environment:
- Account/data:
- Links:

Main checks:
- [ ] 

Regression checks:
- [ ] 

Edge cases:
- [ ] 

What to report:
- actual behavior
- expected behavior
- screenshot/video
- severity
- browser/device
```

## Severity

- `Blocker`: cannot complete the core flow.
- `High`: incorrect or misleading result in an important flow.
- `Medium`: friction, visual issue, or edge-case issue with workaround.
- `Low`: polish, wording, minor inconsistency.

## Tone

Make QA feel approachable. The goal is shared confidence, not finding fault.
