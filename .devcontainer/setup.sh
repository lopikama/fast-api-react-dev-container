#!/bin/bash
set -e

cd /app

# --- Backend ---
if [ ! -f backend/requirements.txt ]; then
  echo "Scaffolding backend..."
  mkdir -p backend/app
  cat > backend/requirements.txt <<EOF
fastapi
uvicorn[standard]
EOF
  cat > backend/app/main.py <<EOF
from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def read_root():
    return {"message": "Hello from FastAPI"}
EOF
fi

echo "Installing backend deps..."
pip install --no-cache-dir -r backend/requirements.txt

# --- Frontend ---
if [ ! -f frontend/package.json ]; then
  echo "Scaffolding frontend..."
  npm create vite@latest frontend -- --template react
fi

echo "Installing frontend deps..."
cd frontend && npm install