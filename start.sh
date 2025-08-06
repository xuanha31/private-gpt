#!/bin/bash

# PrivateGPT Startup Script

echo "Starting PrivateGPT..."

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "Virtual environment not found. Creating one..."
    python3 -m venv venv
fi

# Activate virtual environment
source venv/bin/activate

# Install dependencies if needed
if [ ! -f "venv/lib/python3.13/site-packages/fastapi" ]; then
    echo "Installing dependencies..."
    pip install fastapi uvicorn python-multipart injector pyyaml watchdog transformers docx2txt cryptography
    pip install llama-index-core llama-index-readers-file
    pip install llama-index-llms-llama-cpp
    pip install llama-index-vector-stores-qdrant
    pip install llama-index-embeddings-huggingface
    pip install gradio==4.44.0 ffmpy
    pip install einops
fi

# Start the application
echo "Starting PrivateGPT on http://localhost:8001"
echo "Press Ctrl+C to stop"
PGPT_PROFILES=mock python -m private_gpt