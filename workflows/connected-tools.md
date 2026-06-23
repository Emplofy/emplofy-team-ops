# Workflow: Connected Tools

Use this guide when turning the repository into a live team operating system.

## Recommended Connections

Jira / Atlassian:
- Read: projects, issues, assignees, statuses, comments.
- Write: create/update issues only after explicit user confirmation.
- Main use: ideas to Jira, daily priorities, blockers, status summaries.

GitHub:
- Read: PRs, review requests, CI status, recent merges.
- Write: comments/PR changes only when a developer asks.
- Main use: daily dev focus, review queue, merge readiness.

Slack:
- Read: team channels, mentions, decision threads, QA requests.
- Write: draft first; send only after exact message confirmation.
- Main use: daily brief, reply queue, unresolved questions.

Gmail / Calendar:
- Read: founder/customer follow-ups, meetings, deadlines, prep needs.
- Write: draft first; send/update only after exact confirmation.
- Main use: daily answer queue and meeting prep.

Figma:
- Read: designs, frames, comments.
- Write: only when the user explicitly asks Codex to create or update a design artifact.
- Main use: design review, implementation context, QA checks.

## External Write Policy

Before creating or updating anything outside the repo, Codex must show:

- destination system
- exact object to create/update
- exact title/summary
- exact body/message
- owner/assignee if any
- labels/status/priority if any

Then ask for confirmation.

## Suggested Channels

- `#emplofy-daily`: daily brief and blockers.
- `#emplofy-ideas`: raw CEO/Chief of Staff ideas and product thoughts.
- `#emplofy-qa`: test requests, screenshots, regression notes.
- `#emplofy-dev`: PRs, CI, implementation blockers.

## Soft Defaults

- Daily briefs are drafts unless the team explicitly wants auto-posting.
- Idea triage creates Jira-ready text before creating Jira issues.
- A human decides ownership before development starts.
