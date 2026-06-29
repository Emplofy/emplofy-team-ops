#!/usr/bin/env bash
set -euo pipefail

MODE="${MODE:-${1:-fullstack}}"
DEV_API_URL="${DEV_API_URL:-https://api.dev.emplofy.com/api}"
LOCAL_API_URL="${LOCAL_API_URL:-http://localhost:8000/api}"
LOCAL_SITE_ORIGIN="${LOCAL_SITE_ORIGIN:-http://localhost:3000}"
case "$MODE" in
  fullstack | frontend | backend) ;;
  *)
    printf 'Usage: %s [fullstack|frontend|backend]\n' "$0" >&2
    exit 1
    ;;
esac

if [[ -z "${SESSION_NAME:-}" ]]; then
  case "$MODE" in
    fullstack) SESSION_NAME="emplofy-dev" ;;
    frontend) SESSION_NAME="emplofy-frontend-dev" ;;
    backend) SESSION_NAME="emplofy-backend-dev" ;;
  esac
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

die() {
  printf 'Error: %s\n' "$*" >&2
  exit 1
}

have() {
  command -v "$1" >/dev/null 2>&1
}

looks_like_repo_root() {
  [[ -d "$1/emplofy-backend-python" && -d "$1/emplofy-frontend" ]]
}

resolve_repo_root() {
  if [[ -n "${EMPLOFY_ROOT:-}" ]]; then
    printf '%s\n' "$EMPLOFY_ROOT"
    return
  fi

  if looks_like_repo_root "$PWD"; then
    printf '%s\n' "$PWD"
    return
  fi

  local from_script
  from_script="$(cd "$SCRIPT_DIR/../../../.." && pwd)"
  if looks_like_repo_root "$from_script"; then
    printf '%s\n' "$from_script"
    return
  fi

  local default_root="/Users/artempivovarov/Projects/emplofy"
  if looks_like_repo_root "$default_root"; then
    printf '%s\n' "$default_root"
    return
  fi

  die "Cannot find Emplofy repo root. Run from the repo root or set EMPLOFY_ROOT."
}

copy_env_if_missing() {
  local source_file="$1"
  local target_file="$2"

  if [[ -f "$target_file" ]]; then
    return
  fi

  if [[ -f "$source_file" ]]; then
    cp "$source_file" "$target_file"
    printf 'Created %s from %s\n' "$target_file" "$source_file"
  fi
}

set_env_var() {
  local file="$1"
  local key="$2"
  local value="$3"

  touch "$file"
  if grep -q "^${key}=" "$file"; then
    sed -i.bak "s|^${key}=.*|${key}=${value}|" "$file"
    rm -f "$file.bak"
  else
    printf '%s=%s\n' "$key" "$value" >>"$file"
  fi
}

configure_frontend_api_env() {
  local api_url="$1"
  local absolute_api_url="${api_url%/}/"

  set_env_var "$FRONTEND_DIR/.env" "NEXT_PUBLIC_API_URL" "$api_url"
  set_env_var "$FRONTEND_DIR/apps/web/.env" "NEXT_PUBLIC_API_URL" "$api_url"
  set_env_var "$FRONTEND_DIR/apps/web/.env" "NEXT_PUBLIC_ABSOLUTE_API_URL" "$absolute_api_url"
  set_env_var "$FRONTEND_DIR/apps/web/.env" "NEXT_PUBLIC_SITE_ORIGIN" "$LOCAL_SITE_ORIGIN"
  set_env_var "$FRONTEND_DIR/apps/chrome-extension/.env" "VITE_API_URL" "$api_url"
  set_env_var "$FRONTEND_DIR/apps/chrome-extension/.env" "VITE_APP_URL" "$LOCAL_SITE_ORIGIN"
}

REPO_ROOT="$(resolve_repo_root)"
BACKEND_DIR="$REPO_ROOT/emplofy-backend-python"
FRONTEND_DIR="$REPO_ROOT/emplofy-frontend"

[[ -d "$BACKEND_DIR" ]] || die "Backend directory not found: $BACKEND_DIR"
[[ -d "$FRONTEND_DIR" ]] || die "Frontend directory not found: $FRONTEND_DIR"

have tmux || die "tmux is required"

NEEDS_BACKEND=0
NEEDS_FRONTEND=0
if [[ "$MODE" == "fullstack" || "$MODE" == "backend" ]]; then
  NEEDS_BACKEND=1
fi
if [[ "$MODE" == "fullstack" || "$MODE" == "frontend" ]]; then
  NEEDS_FRONTEND=1
fi

if [[ "$NEEDS_BACKEND" == "1" ]]; then
  have docker || die "docker is required"
  have uv || die "uv is required"

  if docker compose version >/dev/null 2>&1; then
    DOCKER_COMPOSE=(docker compose)
  elif have docker-compose; then
    DOCKER_COMPOSE=(docker-compose)
  else
    die "docker compose or docker-compose is required"
  fi
fi

if [[ "$NEEDS_FRONTEND" == "1" ]]; then
  have pnpm || die "pnpm is required"
fi

if tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
  printf 'Emplofy %s dev stack is already running in tmux session "%s".\n' "$MODE" "$SESSION_NAME"
  printf 'Attach with: tmux attach -t %s\n' "$SESSION_NAME"
  exit 0
fi

if [[ "$NEEDS_BACKEND" == "1" ]]; then
  copy_env_if_missing "$BACKEND_DIR/.env.example" "$BACKEND_DIR/.env"

  printf 'Starting Postgres and Redis...\n'
  (cd "$BACKEND_DIR" && "${DOCKER_COMPOSE[@]}" up -d postgres redis)
fi

if [[ "$NEEDS_FRONTEND" == "1" ]]; then
  copy_env_if_missing "$FRONTEND_DIR/apps/web/.env.example" "$FRONTEND_DIR/apps/web/.env"
  copy_env_if_missing "$FRONTEND_DIR/apps/chrome-extension/.env.example" "$FRONTEND_DIR/apps/chrome-extension/.env"

  if [[ "$MODE" == "frontend" ]]; then
    configure_frontend_api_env "$DEV_API_URL"
    printf 'Configured frontend API env for dev backend: %s\n' "$DEV_API_URL"
  else
    configure_frontend_api_env "$LOCAL_API_URL"
    printf 'Configured frontend API env for local backend: %s\n' "$LOCAL_API_URL"
  fi
fi

if [[ "${SKIP_INSTALL:-0}" != "1" ]]; then
  if [[ "$NEEDS_BACKEND" == "1" && ! -d "$BACKEND_DIR/.venv" ]]; then
    printf 'Installing backend dependencies with uv sync...\n'
    (cd "$BACKEND_DIR" && uv sync)
  fi

  if [[ "$NEEDS_FRONTEND" == "1" && ! -d "$FRONTEND_DIR/node_modules" ]]; then
    printf 'Installing frontend dependencies with pnpm install...\n'
    (cd "$FRONTEND_DIR" && pnpm install)
  fi
fi

if [[ "$NEEDS_BACKEND" == "1" && "${RUN_MIGRATIONS:-0}" == "1" ]]; then
  printf 'Running backend migrations...\n'
  (cd "$BACKEND_DIR" && uv run alembic upgrade head)
fi

if [[ "$NEEDS_BACKEND" == "1" && "${RUN_SEED:-0}" == "1" ]]; then
  printf 'Seeding backend data...\n'
  (cd "$BACKEND_DIR" && uv run env PYTHONPATH=src python -m seed)
fi

if [[ "$NEEDS_BACKEND" == "1" ]]; then
  tmux new-session -d -s "$SESSION_NAME" -n api "cd \"$BACKEND_DIR\" && uv run python -m src.main"
  tmux split-window -h -t "$SESSION_NAME:api" "cd \"$BACKEND_DIR\" && uv run env PYTHONPATH=src celery -A app.celery_app.celery_app worker -l info"
  tmux select-layout -t "$SESSION_NAME:api" even-horizontal >/dev/null
fi

if [[ "$NEEDS_FRONTEND" == "1" ]]; then
  if [[ "$NEEDS_BACKEND" == "1" ]]; then
    tmux new-window -t "$SESSION_NAME:" -n web "cd \"$FRONTEND_DIR\" && pnpm --filter web dev"
  else
    tmux new-session -d -s "$SESSION_NAME" -n web "cd \"$FRONTEND_DIR\" && pnpm --filter web dev"
  fi
  tmux new-window -t "$SESSION_NAME:" -n extension "cd \"$FRONTEND_DIR\" && pnpm --filter @emplofy/chrome-extension dev:watch"
fi

tmux select-window -t "$SESSION_NAME:0"

cat <<EOF
Emplofy $MODE dev stack started in tmux session "$SESSION_NAME".
EOF

if [[ "$NEEDS_FRONTEND" == "1" ]]; then
  cat <<EOF
Web app: http://localhost:3000
EOF
fi

if [[ "$NEEDS_BACKEND" == "1" ]]; then
  cat <<EOF
API:     http://localhost:8000
EOF
fi

cat <<EOF
Attach logs: tmux attach -t $SESSION_NAME
Stop stack:  tmux kill-session -t $SESSION_NAME
EOF
