#!/bin/bash
# Backup script for Redis

set -e

BACKUP_DIR=/backups/redis
DATE=$(date +"%Y%m%d%H%M")

mkdir -p $BACKUP_DIR

redis-cli SAVE
cp /var/lib/redis/dump.rdb $BACKUP_DIR/dump_$DATE.rdb

# Optional: upload to S3
# aws s3 cp $BACKUP_DIR/dump_$DATE.rdb s3://taskapp-backups/redis/
