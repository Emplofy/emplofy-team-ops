---
name: emplofy-idea-to-jira
description: Turn raw Emplofy ideas, CEO or Chief of Staff notes, customer feedback, meeting notes, QA findings, and product suggestions into concise briefs and Jira-ready work. Use when asked to triage ideas, create Jira tickets, convert notes to backlog items, classify work as clarify/experiment/implement/park, or prepare requirements for developers.
---

# Emplofy Idea to Jira

## Overview

Use this skill to gently turn messy product input into useful work. Preserve the original intent, reduce ambiguity, and only create Jira-ready output when the idea is actually ready for implementation.

Read `references/emplofy-context.md` when the request does not already provide enough team, product, or Jira context.

## Workflow

1. Capture the raw input without judging or over-formatting it.
2. Extract user/business problem, desired outcome, affected surfaces, urgency, risk, constraints, and missing decisions.
3. Classify the item as one of:
   - `clarify`: useful but blocked by missing context
   - `experiment`: needs a small validation step before implementation
   - `implement`: ready for Jira and developer ownership
   - `park`: valuable but not now
4. Ask at most 3 blocking questions if the classification is `clarify`.
5. Propose the smallest validation step if the classification is `experiment`.
6. Draft a Jira-ready ticket only if the classification is `implement`.
7. If connected Jira tools are available and the user wants a ticket created, ask for explicit confirmation of the exact project, issue type, summary, description, priority, labels, and assignee before making the external change.

## Jira-Ready Output

Use this shape:

```md
Classification:

Summary:

User/Business Value:

Context:

Scope:

Non-Goals:

Acceptance Criteria:
- [ ] 

Affected Surfaces:
- 

QA Notes:

Suggested Metadata:
- Issue type:
- Priority:
- Owner:
- Labels:

Open Questions:
- 
```

## Classification Guide

Choose `implement` only when acceptance criteria are clear enough for a developer to start.

Choose `experiment` when the idea depends on user response, design confidence, market uncertainty, or a quick prototype.

Choose `clarify` when the problem, owner, or desired behavior is unclear.

Choose `park` when it is sensible but not timely.

## Tone

Be warm and practical. Do not punish messy input. Do not inflate small ideas into large projects. Keep Jira text clear enough that a teammate can understand it tomorrow.
