---
name: run-emplofy-fullstack-dev
description: Start the full Emplofy local development stack. Use when the user asks to run fullstack Emplofy locally, start all local dev services together, or bring up backend API, Celery, Postgres, Redis, web app, and Chrome extension dev build in one session.
---

# Run Emplofy Fullstack Dev

## Quick Start

Run:

```bash
.agents/skills/run-emplofy-fullstack-dev/scripts/start-local-dev.sh
```

This starts `tmux` session `emplofy-dev` with:

- Postgres and Redis through Docker Compose
- Backend API on `http://localhost:8000`
- Celery worker
- Web app on `http://localhost:3000`
- Chrome extension watch build
- Frontend env configured to use the local backend: `http://localhost:8000/api`

After launch, tell the user:

- Logs: `tmux attach -t emplofy-dev`
- Stop: `tmux kill-session -t emplofy-dev`

## Notes

The script delegates to the shared `run-emplofy-dev` runner in `fullstack` mode. It creates missing local `.env` files from examples and updates only frontend API URL keys so the frontend points at the local backend.
