#!/bin/bash
# Backup script for PostgreSQL

set -e

BACKUP_DIR=/backups/postgres
DATE=$(date +"%Y%m%d%H%M")

mkdir -p $BACKUP_DIR

pg_dump -U postgres -h localhost taskappdb > $BACKUP_DIR/taskappdb_backup_$DATE.sql

# Optional: upload to S3 or other storage
# aws s3 cp $BACKUP_DIR/taskappdb_backup_$DATE.sql s3://taskapp-backups/postgres/
