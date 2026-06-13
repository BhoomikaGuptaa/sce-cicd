#!/bin/bash

while true; do
    echo "Starting SCE CICD Server..."
    python server.py "$@"
    EXIT_CODE=$?

    if [ $EXIT_CODE -eq 10 ]; then
        echo "Self-update triggered. Pulling latest changes..."
        git pull origin main
        PULL_EXIT_CODE=$?

        COMMIT_HASH=$(git log -1 --pretty=%H)
        COMMIT_TITLE=$(git log -1 --pretty=%s)

        pip install -r requirements.txt

        if [ $PULL_EXIT_CODE -ne 0 ]; then
            echo "Git pull failed. Sending failure notification..."
            python server.py \
                --notify-restart-only \
                --restart-embed-status failure \
                --restart-commit-hash "$COMMIT_HASH" \
                --restart-commit-title "$COMMIT_TITLE"
            break
        fi

        echo "Restarting..."
        sleep 2

        python server.py "$@" \
            --restart-embed-status success \
            --restart-commit-hash "$COMMIT_HASH" \
            --restart-commit-title "$COMMIT_TITLE"

        RESTART_EXIT_CODE=$?

        if [ $RESTART_EXIT_CODE -eq 10 ]; then
            continue
        fi

        if [ $RESTART_EXIT_CODE -ne 0 ]; then
            echo "Restarted server exited with code $RESTART_EXIT_CODE. Sending failure notification..."
            python server.py \
                --notify-restart-only \
                --restart-embed-status failure \
                --restart-commit-hash "$COMMIT_HASH" \
                --restart-commit-title "$COMMIT_TITLE"
            break
        fi

        break
    fi

    echo "Server exited with code $EXIT_CODE. Stopping loop."
    break
done