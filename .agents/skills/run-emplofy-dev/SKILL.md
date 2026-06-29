---
name: run-emplofy-dev
description: Start and manage the full Emplofy local development stack. Use when the user asks to run Emplofy locally, start all dev services, bring up the frontend/backend together, launch the local API, web app, Chrome extension dev build, Celery worker, Postgres, or Redis for development.
---

# Run Emplofy Dev

## Quick Start

From the repository root, run one of:

```bash
.agents/skills/run-emplofy-dev/scripts/start-local-dev.sh fullstack
.agents/skills/run-emplofy-dev/scripts/start-local-dev.sh frontend
.agents/skills/run-emplofy-dev/scripts/start-local-dev.sh backend
```

The `fullstack` mode starts a `tmux` session named `emplofy-dev` with:

- Docker Compose infrastructure from `emplofy-backend-python/docker-compose.yml`: Postgres and Redis
- Backend API: `uv run python -m src.main`
- Celery worker: `uv run env PYTHONPATH=src celery -A app.celery_app.celery_app worker -l info`
- Web app: `pnpm --filter web dev`
- Chrome extension watch build: `pnpm --filter @emplofy/chrome-extension dev:watch`

The `backend` mode starts only Postgres, Redis, backend API, and Celery worker in `emplofy-backend-dev`.

The `frontend` mode starts only the web app and Chrome extension watch build in `emplofy-frontend-dev`.

Frontend API env is mode-specific:

- `fullstack` configures frontend env to use local backend: `http://localhost:8000/api`
- `frontend` configures frontend env to use dev backend: `https://api.dev.emplofy.com/api`
- `backend` does not change frontend env

After launch, tell the user:

- Web app: `http://localhost:3000`
- API: `http://localhost:8000`
- Logs: `tmux attach -t emplofy-dev`
- Stop everything: `tmux kill-session -t emplofy-dev`

## Workflow

1. Check the current working directory. If it is not the Emplofy repo root, `cd` to the directory containing `emplofy-backend-python` and `emplofy-frontend`.
2. Run the bundled script above.
3. If dependencies are missing, let the script install them. It runs `uv sync` only when `emplofy-backend-python/.venv` is missing and `pnpm install` only when `emplofy-frontend/node_modules` is missing.
4. If sandboxing blocks Docker, network, or long-running process access, rerun the same command with approval/escalation.
5. If a session already exists, do not start duplicate services. Report that the stack is already running and offer `tmux attach -t emplofy-dev`.

## Environment Files

The script creates local env files from examples only when missing:

- `emplofy-backend-python/.env` from `.env.example`
- `emplofy-frontend/apps/web/.env` from `.env.example`
- `emplofy-frontend/apps/chrome-extension/.env` from `.env.example`

Never overwrite existing `.env` files. If the API starts but calls to external services fail, remind the user to fill real keys for Twilio, AWS, Anthropic, or OpenAI in `emplofy-backend-python/.env`.

## Options

Set these environment variables before running the script when needed:

```bash
SESSION_NAME=emplofy-dev-alt .agents/skills/run-emplofy-dev/scripts/start-local-dev.sh fullstack
SKIP_INSTALL=1 .agents/skills/run-emplofy-dev/scripts/start-local-dev.sh frontend
RUN_SEED=1 .agents/skills/run-emplofy-dev/scripts/start-local-dev.sh backend
RUN_MIGRATIONS=1 .agents/skills/run-emplofy-dev/scripts/start-local-dev.sh backend
```

- `SESSION_NAME` changes the tmux session name.
- `SKIP_INSTALL=1` skips `uv sync` and `pnpm install`.
- `RUN_SEED=1` runs `uv run env PYTHONPATH=src python -m seed` before starting services.
- `RUN_MIGRATIONS=1` runs `uv run alembic upgrade head` before starting services.
- `DEV_API_URL` overrides the frontend-only backend URL.
- `LOCAL_API_URL` overrides the fullstack backend URL.

## Troubleshooting

- If `tmux` is missing, install it or start the same commands manually in separate terminals.
- If ports `3000`, `5432`, `6379`, or `8000` are already in use, stop the conflicting local service before restarting.
- If Docker is not running, start Docker Desktop and rerun the script.
- If the frontend cannot reach the backend, verify `NEXT_PUBLIC_API_URL=http://localhost:8000/api` in `emplofy-frontend/apps/web/.env`.
