# Database Design Decisions

## PostgreSQL

- Use UUID v4 as primary keys for all transactional tables to ensure uniqueness and scalability.
- Raw_orders staging table to ingest raw JSON order data before processing.
- Orders table partitioned by created_at month for performance and maintenance.
- Indexes on frequently queried columns such as customer_id and order_status.

## Redis

- Cache inventory availability with TTL to reduce database load.
- Cache invalidation implemented on inventory updates.

## Kafka

- Topics configured with appropriate partition counts and retention policies.
- Dead Letter Queues (DLQ) set up for error handling.

## Neo4j

- Warehouse layout modeled with nodes for Warehouse, Aisle, Section, and Product.
- Relationships represent physical layout and connectivity for route optimization.

## Indexing and Partitioning

- Orders partitioned monthly by created_at.
- Inventory partitioned by warehouse_id.

## Archival

- Data older than 1 year archived to S3 Glacier Deep Archive.

## Backup and Restore

- Regular backups using pg_dump and pg_restore.
- Encryption at rest and in transit validated.
