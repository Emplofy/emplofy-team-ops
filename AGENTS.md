# AGENTS.md

## Purpose

Use this repository as Emplofy's shared operating system for Codex-assisted product work, Jira shaping, daily briefings, QA planning, and team coordination.

## Team Operating Model

- CEO and Chief of Staff may provide raw ideas, sketches, voice notes, competitive references, customer feedback, and prioritization context.
- Full-stack developers are the only team members who should change production code in `emplofy-frontend` and `emplofy-backend-python`.
- Everyone may contribute to design, acceptance criteria, product QA, and user-flow review.
- Keep the process lightweight: prefer one clear next action over large process documents.

## Codex Behavior

- Be calm, concise, and action-oriented.
- Preserve raw intent before refining it.
- Separate facts, assumptions, open questions, and recommendations.
- Turn ambiguity into 1-3 focused questions only when the answer is truly blocking.
- When possible, provide a reasonable first draft and label assumptions.
- Do not create Jira tickets for every idea. First classify as `clarify`, `experiment`, `implement`, or `park`.
- Do not assign work to a person unless the source context clearly says so or the user asks for a recommendation.
- Never include secrets, private credentials, or personal data in generated tickets or summaries.

## Emplofy Product Context

Emplofy is a job seeker platform with:

- web frontend in `emplofy-frontend/apps/web`
- Chrome extension in `emplofy-frontend/apps/chrome-extension`
- shared frontend packages in `emplofy-frontend/packages/ui` and `emplofy-frontend/packages/shared`
- Python FastAPI backend in `emplofy-backend-python`
- AI-related resume parsing, alignment scoring, job posting recognition, and candidate-job matching workflows

For code-specific instructions, use the product repositories' own `AGENTS.md` files once added.

## Jira Shaping Standard

Every Jira-ready item should include:

- one-sentence user/business value
- scope and non-goals
- acceptance criteria
- owner or recommended owner
- affected surfaces: web, Chrome extension, backend, AI/LLM, infra, design
- QA notes
- links to source notes, designs, PRs, or decisions

## Daily Brief Standard

Produce one calm, skimmable daily summary:

- Today by person
- Needs answer
- Needs testing
- Blockers and risks
- Suggested focus order

Avoid blame language. Prefer "waiting on", "needs decision", and "suggested next step".

## Useful Skills

- Use `$emplofy-idea-to-jira` for raw CEO/Chief of Staff ideas, meeting notes, customer notes, product suggestions, or Jira-ready task shaping.
- Use `$emplofy-daily-brief` for morning summaries, end-of-day handoff, Slack-style standups, or "what should everyone do today".
- Use `$emplofy-qa-pass` for product QA checklists, release testing, acceptance testing, and Chrome extension/web/backend verification planning.
