#!/bin/bash

# Ensure script runs as root
if [[ $EUID -ne 0 ]]; then
   echo "This script must be run as root" 
   exit 1
fi

echo "--- Starting System Update: $(date) ---"

# Update package lists and upgrade
if command -v dnf &> /dev/null; then
    dnf update -y
elif command -v apt-get &> /dev/null; then
    apt-get update && apt-get upgrade -y
fi

# Check if reboot is required
if [ -f /var/run/reboot-required ]; then
    echo "CRITICAL: A reboot is required to apply updates."
fi

echo "--- Update Complete ---"
