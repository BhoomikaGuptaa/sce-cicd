#!/bin/bash

while true; do
    echo "Starting SCE CICD Server..."
    python server.py "$@"
    EXIT_CODE=$?

    if [ $EXIT_CODE -eq 10 ]; then
        echo "Self-update triggered. Pulling latest changes..."
        git pull origin main
        pip install -r requirements.txt
        echo "Restarting..."
        sleep 2
        continue
    fi

    echo "Server exited with code $EXIT_CODE. Stopping loop."
    break
done