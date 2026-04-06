#!/bin/bash

SERVICES=("docker" "sshd" "nginx")

for SVC in "${SERVICES[@]}"; do
    if ! systemctl is-active --quiet "$SVC"; then
        echo "WARNING: $SVC is down. Attempting restart..."
        systemctl restart "$SVC"
        if systemctl is-active --quiet "$SVC"; then
            echo "SUCCESS: $SVC restarted."
        else
            echo "FAIL: Could not restart $SVC."
        fi
    else
        echo "$SVC is running."
    fi
done
