# Backup Procedures and Disaster Recovery

## Backup Procedures
- Daily full backups using pg_dump.
- Incremental backups every 15 minutes.
- Backups encrypted using AWS KMS keys.
- Backups stored in secure S3 buckets with lifecycle policies.

## Disaster Recovery
- Recovery Time Objective (RTO): 4 hours.
- Recovery Point Objective (RPO): 15 minutes.
- Monthly restore tests to validate backup integrity and recovery process.
- Automated restore test scripts available.

## Testing Protocols
- Regular validation of encryption at rest and in transit.
- Monitoring and alerting on backup success/failure.
- Documentation updated with each test and incident.

## Roles and Responsibilities
- Database team manages backup and recovery operations.
- Security team manages encryption keys and access controls.

## References
- See backup_plan.md and disaster_recovery_tests.sh for detailed procedures and scripts.
