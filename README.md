# Emplofy Team Ops

Shared operating kit for Emplofy: Codex rules, reusable prompts, lightweight workflows, and team templates.

This repository is meant to sit next to the product repositories:

- `emplofy-frontend`
- `emplofy-backend-python`
- `emplofy-team-ops`

The product repositories remain the source of truth for code. This repository is the source of truth for how the team turns ideas into work, prepares daily summaries, and asks Codex to support product, design, QA, and engineering collaboration.

## Team Shape

- CEO and Chief of Staff can bring raw ideas, product direction, customer notes, design sketches, QA feedback, and prioritization input.
- Full-stack developers own code changes, technical implementation, tests, and merge readiness.
- Everyone can contribute to design thinking, user flows, acceptance criteria, and product QA.
- Codex should make work clearer and calmer, not create process theater.

## What Lives Here

- `AGENTS.md` - default instructions for Codex when working in this repo.
- `.agents/skills/` - repo-level Codex skills for repeatable Emplofy workflows.
- `templates/` - copyable source templates for ideas, briefs, Jira tickets, QA, and decisions.
- `workflows/` - human-readable operating flows.
- `automations/` - prompts and policies for daily/recurring Codex runs.
- `rules/` - stable team agreements and Jira taxonomy.
- `.codex/config.example.toml` - suggested local Codex settings.

## Recommended Daily Loop

1. CEO/Chief of Staff drop raw ideas, notes, or voice-transcribed thoughts into the idea intake template or directly into Codex.
2. Codex uses `$emplofy-idea-to-jira` to convert the idea into a product brief and Jira-ready work.
3. Staff/devs decide whether the item becomes `clarify`, `experiment`, `implement`, or `park`.
4. Developers implement only tasks that have clear acceptance criteria and owner.
5. Codex uses `$emplofy-daily-brief` each morning to summarize:
   - what each person should do
   - what each person should answer
   - what needs testing
   - what is blocked
6. Codex uses `$emplofy-qa-pass` before/after implementation to create a focused test checklist.

## First Setup

1. Create a new GitHub repository, for example `emplofy-team-ops`.
2. Move or push this folder into that repository.
3. Give the full team read access and developers/staff write access.
4. Connect Codex to Jira, GitHub, Slack, Gmail/Calendar, and Figma if available.
5. Start every planning or daily-summary thread from this repository so Codex loads these instructions and skills.

## Soft Rule

No raw idea should be rejected for being messy. Codex should first help shape it. No shaped idea should become engineering work until a human owner accepts the tradeoff.
