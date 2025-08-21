# AES-256 Encryption Setup Using AWS KMS and EBS

## Overview
This document outlines the setup and configuration of AES-256 encryption at rest for all databases and backups using AWS Key Management Service (KMS) and Elastic Block Store (EBS) encryption.

## AWS KMS Configuration
- Create a Customer Master Key (CMK) in AWS KMS.
- Define key policies to restrict access to authorized roles and services.
- Enable automatic key rotation for enhanced security.

## EBS Encryption
- Use encrypted EBS volumes for database storage.
- Attach encrypted volumes to database instances.
- Ensure snapshots and backups are also encrypted.

## Database Configuration
- Configure PostgreSQL to use encrypted storage volumes.
- Use encrypted backups with AWS KMS keys.

## Backup Encryption
- Use AWS KMS keys to encrypt backup files.
- Ensure backup tools support encryption (e.g., pg_dump with encryption wrappers).

## Best Practices
- Regularly audit KMS key usage and access logs.
- Rotate keys periodically.
- Use IAM roles with least privilege.
- Monitor encryption status and alerts.

## References
- AWS KMS Documentation: https://docs.aws.amazon.com/kms/
- AWS EBS Encryption: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/EBSEncryption.html
