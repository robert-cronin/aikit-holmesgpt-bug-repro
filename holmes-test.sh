#!/bin/bash
set -e

DEPLOYMENT_NAME="llama3-1b"
PORT="8080"

# Navigate to the holmes repo (git submodule in root)
REPO_ROOT="$(pwd)"
cd "$REPO_ROOT/holmesgpt"

# Install dependencies if not already done
if [ ! -d ".venv" ]; then
    echo "📦 Installing HolmesGPT dependencies..."
    poetry install --with=dev
fi

# Set environment variables for local model testing
export RUN_LIVE=true
export MODEL="openai/llama-3.2-1b-instruct"
export OPENAI_API_BASE="http://localhost:$PORT/v1"
export OPENAI_API_KEY="not-needed"

# Run simple query
poetry run holmes ask "what pods are failing?" --model="openai/llama-3.2-1b-instruct"
