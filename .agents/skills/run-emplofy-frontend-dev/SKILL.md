---
name: run-emplofy-frontend-dev
description: Start the Emplofy frontend local development stack only. Use when the user asks to run frontend, web, Next.js, UI, client app, or Chrome extension development without starting the Python backend services.
---

# Run Emplofy Frontend Dev

## Quick Start

Run:

```bash
.agents/skills/run-emplofy-frontend-dev/scripts/start-local-dev.sh
```

This starts `tmux` session `emplofy-frontend-dev` with:

- Web app: `pnpm --filter web dev`, usually on `http://localhost:3000`
- Chrome extension watch build: `pnpm --filter @emplofy/chrome-extension dev:watch`
- Frontend env configured to use the dev backend: `https://api.dev.emplofy.com/api`

After launch, tell the user:

- Logs: `tmux attach -t emplofy-frontend-dev`
- Stop: `tmux kill-session -t emplofy-frontend-dev`

## Notes

The script delegates to the shared `run-emplofy-dev` runner in `frontend` mode. It creates missing frontend `.env` files from examples and updates only frontend API URL keys so the frontend points at the dev backend.
