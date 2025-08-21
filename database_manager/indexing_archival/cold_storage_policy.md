# Cold Storage and Archival Policy

## Overview
Data older than 1 year will be archived to AWS S3 Glacier Deep Archive to reduce primary database storage costs and maintain compliance.

## Archival Process
- Export data older than 1 year from Orders and Inventory tables.
- Upload exported data to S3 Glacier Deep Archive.
- Delete archived data from primary database after successful upload.

## Retention
- Archived data will be retained in Glacier Deep Archive for a minimum of 7 years.

## Access
- Archived data can be restored on demand but with a retrieval delay.

## Security
- All archived data will be encrypted using AWS KMS.

## Monitoring
- Archival jobs will log success and failure.
- Alerts will be configured for failures.
