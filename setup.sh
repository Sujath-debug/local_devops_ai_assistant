#!/bin/bash

set -e

echo "Installing Ollama..."
if ! command -v ollama &> /dev/null; then
  curl -fsSL https://ollama.com/install.sh | sh
else
  echo "Ollama already installed"
fi

echo "Pulling model (gemma4:e2b)..."
ollama pull gemma4:e2b

echo "Starting Ollama server..."
nohup ollama serve > ollama.log 2>&1 &

sleep 5

echo "Installing Open WebUI..."
pip install --upgrade open-webui

echo "Starting Open WebUI..."
nohup open-webui serve > webui.log 2>&1 &

echo "Setup complete"
echo "Open http://localhost:8080 and select model: gemma4:e2b"