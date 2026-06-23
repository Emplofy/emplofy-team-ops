# Emplofy Context for Idea Triage

## Product Surfaces

- Web app: candidate-facing product experience.
- Chrome extension: opportunity capture, sidepanel/popup, LinkedIn/job page context.
- Backend/API: FastAPI service with modules such as auth, users, companies, portfolio, job posting, campaign applications, alignment, resume, dashboard, beta users.
- Shared frontend packages: `@emplofy/ui` and `@emplofy/shared`.
- AI workflows: resume parsing, job posting recognition, alignment scoring, candidate-job matching.

## Team Roles

- CEO: product direction, business priority, customer narrative.
- Chief of Staff: cross-functional coordination, decisions, follow-through.
- Full-stack developers: implementation, tests, code review, merge readiness.

## Classification

- `clarify`: not ready because problem, outcome, owner, or scope is unclear.
- `experiment`: validate before implementation.
- `implement`: ready for a Jira ticket and developer ownership.
- `park`: keep searchable, do not action now.

## Jira Labels

Use labels such as:

- `surface:web`
- `surface:chrome-extension`
- `surface:backend`
- `surface:ai`
- `needs:design`
- `needs:decision`
- `needs:qa`
- `source:ceo`
- `source:chief-of-staff`
- `source:customer`
