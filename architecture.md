# Architecture

## Overview

This project implements a local AI inference stack suitable for DevOps use cases.

## Components

1. Open WebUI

   * Browser-based interface
   * Provides chat-style interaction
   * Connects to local Ollama API

2. Ollama

   * Local model runtime and HTTP server
   * Default endpoint: http://localhost:11434
   * Handles model loading, inference, and request routing

3. Gemma Model

   * Open-source LLM
   * Runs entirely on local hardware
   * No external calls required

4. Hardware (CPU)

   * Executes inference
   * Performance depends on RAM and CPU

## Request Flow

User Input
→ Open WebUI
→ HTTP request to Ollama (localhost:11434)
→ Model inference (Gemma)
→ Response returned to UI

## Key Properties

* Local-first: no outbound API calls
* Deterministic cost: zero per-request billing
* Secure: data remains on-device

## Trade-offs

* Higher latency vs cloud GPUs
* Limited model capability compared to top-tier APIs
* Resource constrained by local machine

## Scaling Options

* Use smaller models for speed
* Upgrade hardware (more RAM/CPU)
* Run on GPU-enabled machines (future)
