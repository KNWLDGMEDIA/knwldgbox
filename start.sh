#!/bin/bash

echo "🚀 Starting KNWLDGBox..."

# Cleanup function to kill all background processes when the script stops (Ctrl+C)
cleanup() {
    echo -e "\n🛑 Stopping servers..."
    kill $(jobs -p) 2>/dev/null
    exit
}

# Trap SIGINT (Ctrl+C) and SIGTERM and call the cleanup function
trap cleanup SIGINT SIGTERM

# Start the Backend in the uv environment of backend/
echo "📡 Starting Backend (FastAPI)..."
bash -c "cd backend && uv run uvicorn main:app --reload --host 127.0.0.1 --port 8000" &

# Start the Frontend
echo "💻 Starting Frontend (Vue/Vite)..."
cd app && npm run dev
