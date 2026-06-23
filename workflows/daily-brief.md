# Workflow: Daily Brief

Use this once each workday to create a calm, practical summary for the team.

## Desired Sources

- Jira assigned issues, stale issues, blockers, and priorities
- GitHub PRs, review requests, CI failures
- Slack messages that mention the team or require reply
- Calendar meetings and deadlines
- QA requests and product feedback
- Yesterday's unfinished items

## Flow

1. Gather source context from connected tools.
2. Group by person and action type.
3. Keep the brief short.
4. Separate:
   - do today
   - answer
   - test
   - decide
   - blocked
5. End with a suggested focus order.

## Good Prompt

```text
Use $emplofy-daily-brief.

Prepare today's team summary.
Include work to do, messages to answer, decisions needed, and things to test.
Keep it calm and action-focused.
```

## Output

- Today by person
- Needs answer
- Needs testing
- Blockers and risks
- Suggested focus order
