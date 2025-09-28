#!/bin/bash

podman run -d --device /dev/kfd --device /dev/dri -v ollama:/root/.ollama -p 11434:11434 --name ollama --replace --network=local-llm ollama/ollama:rocm

podman run -d -v open-webui:/app/backend/data --replace -e OLLAMA_BASE_URL=http://ollama:11434 --name open-webui --network=local-llm -p 0.0.0.0:8080:8080  ghcr.io/open-webui/open-webui:main

until podman logs open-webui 2>&1 | grep -q "Started server process"; do
	sleep 5
	echo "waiting until ollama & open-webui start..."
done


firefox "http://127.0.0.1:8080/"
