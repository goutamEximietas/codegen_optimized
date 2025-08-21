#!/bin/bash
# Restore script for Redis

set -e

BACKUP_FILE=$1

if [ -z "$BACKUP_FILE" ]; then
  echo "Usage: $0 <backup-file>"
  exit 1
fi

cp $BACKUP_FILE /var/lib/redis/dump.rdb
redis-cli shutdown
redis-server &
