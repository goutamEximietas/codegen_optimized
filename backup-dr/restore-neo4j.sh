#!/bin/bash
# Restore script for Neo4j

set -e

BACKUP_DIR=$1

if [ -z "$BACKUP_DIR" ]; then
  echo "Usage: $0 <backup-directory>"
  exit 1
fi

neo4j-admin restore --from=$BACKUP_DIR --force
