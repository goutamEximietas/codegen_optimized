#!/bin/bash
# Backup script for Neo4j

set -e

BACKUP_DIR=/backups/neo4j
DATE=$(date +"%Y%m%d%H%M")

mkdir -p $BACKUP_DIR

neo4j-admin backup --backup-dir=$BACKUP_DIR --name=taskapp_backup_$DATE

# Optional: upload to S3
# aws s3 cp $BACKUP_DIR/taskapp_backup_$DATE s3://taskapp-backups/neo4j/
