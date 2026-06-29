---
name: run-emplofy-backend-dev
description: Start the Emplofy backend local development stack only. Use when the user asks to run backend, API, FastAPI, Python server, Celery worker, Postgres, Redis, or backend services without starting the frontend.
---

# Run Emplofy Backend Dev

## Quick Start

Run:

```bash
.agents/skills/run-emplofy-backend-dev/scripts/start-local-dev.sh
```

This starts `tmux` session `emplofy-backend-dev` with:

- Postgres and Redis through Docker Compose
- Backend API: `uv run python -m src.main`, usually on `http://localhost:8000`
- Celery worker: `uv run env PYTHONPATH=src celery -A app.celery_app.celery_app worker -l info`

After launch, tell the user:

- Logs: `tmux attach -t emplofy-backend-dev`
- Stop: `tmux kill-session -t emplofy-backend-dev`

## Options

Use backend-only setup options when needed:

```bash
RUN_SEED=1 .agents/skills/run-emplofy-backend-dev/scripts/start-local-dev.sh
RUN_MIGRATIONS=1 .agents/skills/run-emplofy-backend-dev/scripts/start-local-dev.sh
```

## Notes

The script delegates to the shared `run-emplofy-dev` runner in `backend` mode. It creates missing backend `.env` from `.env.example`, but never overwrites an existing `.env`.
