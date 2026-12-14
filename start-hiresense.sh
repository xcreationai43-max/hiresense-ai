#!/bin/sh
set -eu
export CORS_ALLOWED_ORIGINS="${CORS_ALLOWED_ORIGINS:-https://hiresenseai-43.vercel.app}"
export GOOGLE_CLIENT_ID="${GOOGLE_CLIENT_ID:-969446861510-u1r029li3nau61iljmfueblcsh9hdtdp.apps.googleusercontent.com}"
export OLLAMA_ENABLED=false COPILOT_SDK_ENABLED=false
cd backend
exec ../.venv/bin/python -m uvicorn app.main:app --host 0.0.0.0 --port "$PORT"
