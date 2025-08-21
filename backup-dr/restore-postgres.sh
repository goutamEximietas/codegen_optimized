#!/bin/bash
# Restore script for PostgreSQL

set -e

BACKUP_FILE=$1

if [ -z "$BACKUP_FILE" ]; then
  echo "Usage: $0 <backup-file>"
  exit 1
fi

psql -U postgres -h localhost taskappdb < $BACKUP_FILE
