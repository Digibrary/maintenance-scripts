#!/bin/bash

LOG_DIR="/var/log"
DAYS_TO_KEEP=7

echo "Cleaning up files older than $DAYS_TO_KEEP days..."

# Remove old rotated logs
find $LOG_DIR -name "*.gz" -type f -mtime +$DAYS_TO_KEEP -delete
find $LOG_DIR -name "*.1" -type f -mtime +$DAYS_TO_KEEP -delete

# Clear /tmp files
find /tmp -type f -atime +2 -delete

echo "Disk space after cleanup:"
df -h /
