# Local DevOps AI Assistant (Ollama + Gemma + Open WebUI)

A fully local, privacy-first AI assistant for DevOps workflows. This project runs a language model on your machine using Ollama and exposes it via a browser UI (Open WebUI). No API keys, no external calls, and no usage costs.

## Why this project

Most AI tools require:

* API keys and billing
* Sending code and logs to external services
* Rate limits

This project runs everything locally, enabling:

* Secure handling of sensitive code
* Offline usage
* Predictable, zero cost

## Architecture

Open WebUI (browser UI)
↓
Ollama (local HTTP API at http://localhost:11434)
↓
Gemma model (local LLM)
↓
CPU (local machine)

## Features

* Local-only inference (no data leaves your machine)
* Zero cost after setup
* Works offline after model download
* DevOps-focused use cases (Kubernetes, Terraform, CI/CD, troubleshooting)
* Simple browser UI

## Prerequisites

* macOS/Linux/Windows
* Python 3.10+
* Internet access (one-time, to download model)

## Setup

1. Install Ollama
   curl -fsSL https://ollama.com/install.sh | sh

2. Pull a model (choose based on your machine)
   ollama pull gemma4:e2b

3. Start Ollama
   ollama serve

4. Install and run Open WebUI
   pip install open-webui
   open-webui serve

5. Open the UI
   http://localhost:8080

6. Select model
   gemma4:e2b

## Quick Start Prompts

* Kubernetes:
  Generate a Kubernetes Deployment YAML for nginx with 2 replicas, resource limits, and liveness probe.

* Terraform:
  Create a Terraform module for AWS S3 with versioning and encryption enabled.

* Troubleshooting:
  A pod is in CrashLoopBackOff. Provide a step-by-step debugging checklist.

## Performance Notes

* On 8 GB RAM / CPU-only systems, expect slower responses.
* Use concise prompts and smaller outputs.
* Consider smaller models (e.g., gemma:2b) for faster responses.

## Limitations

* Slower than cloud models on low-spec hardware
* Lower reasoning capability compared to top-tier cloud models
* Limited context window for very large files/logs

## Security

* Data remains local
* Avoid pasting secrets if your machine is shared
* Ensure local environment is secured

## Roadmap

* Add smaller/faster models
* VS Code integration workflows
* Extended DevOps prompt library
* Benchmarking and performance tuning guide

## Architecure Images

* Checkout the foders "screenshots" and "architecture" for images

## Author

Sujath Ali
Principal DevOps Engineer
