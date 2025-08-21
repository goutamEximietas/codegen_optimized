#!/bin/bash

# Script to enable EBS encryption and configure AWS KMS keys for database volumes

# Variables
VOLUME_ID="vol-xxxxxxxx"
KMS_KEY_ID="arn:aws:kms:region:account-id:key/key-id"

# Enable encryption on EBS volume (Note: Encryption can only be enabled during volume creation)
# Create a snapshot of the unencrypted volume
SNAPSHOT_ID=$(aws ec2 create-snapshot --volume-id $VOLUME_ID --description "Snapshot before encryption" --query SnapshotId --output text)

# Wait for snapshot completion
aws ec2 wait snapshot-completed --snapshot-ids $SNAPSHOT_ID

# Create encrypted volume from snapshot
ENCRYPTED_VOLUME_ID=$(aws ec2 create-volume --snapshot-id $SNAPSHOT_ID --availability-zone us-east-1a --encrypted --kms-key-id $KMS_KEY_ID --query VolumeId --output text)

# Attach encrypted volume to instance (replace INSTANCE_ID and DEVICE_NAME accordingly)
aws ec2 attach-volume --volume-id $ENCRYPTED_VOLUME_ID --instance-id i-xxxxxxxx --device /dev/xvdf

# Cleanup: Optionally delete old unencrypted volume and snapshot
# aws ec2 delete-volume --volume-id $VOLUME_ID
# aws ec2 delete-snapshot --snapshot-id $SNAPSHOT_ID

# Note: Modify INSTANCE_ID, DEVICE_NAME, VOLUME_ID, KMS_KEY_ID as per your environment

# Verify encryption status
aws ec2 describe-volumes --volume-ids $ENCRYPTED_VOLUME_ID --query "Volumes[0].Encrypted" --output text
