# Schema Design Rationale

## Orders
- UUID v4 primary keys for uniqueness and scalability.
- Status tracking with order_status field.
- Timestamps for creation and updates.

## Inventory
- Tracks quantity and reserved stock per product and warehouse.
- Indexed on product_id and warehouse_id for fast lookups.

## Stock Adjustments
- Records adjustments to inventory quantities.
- References inventory table.

## Warehouse Tasks
- Tracks tasks with status and assignment.
- Timestamps for scheduling and completion.

## General
- Use of triggers to maintain updated_at timestamps.
- Indexes to optimize common queries.
