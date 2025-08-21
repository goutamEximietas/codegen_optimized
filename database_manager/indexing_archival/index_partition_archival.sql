-- Indexing and Partitioning strategies for large datasets

-- Indexes for Orders
CREATE INDEX IF NOT EXISTS idx_orders_customer_id ON orders (customer_id);
CREATE INDEX IF NOT EXISTS idx_orders_order_status ON orders (order_status);

-- Partition Orders table by created_at (monthly partitions)
CREATE TABLE IF NOT EXISTS orders_y2024m01 PARTITION OF orders
    FOR VALUES FROM ('2024-01-01') TO ('2024-02-01');

CREATE TABLE IF NOT EXISTS orders_y2024m02 PARTITION OF orders
    FOR VALUES FROM ('2024-02-01') TO ('2024-03-01');

-- Indexes for Inventory
CREATE INDEX IF NOT EXISTS idx_inventory_product_id ON inventory (product_id);

-- Partition Inventory table by warehouse_id
CREATE TABLE IF NOT EXISTS inventory_w1 PARTITION OF inventory
    FOR VALUES IN ('W1');

CREATE TABLE IF NOT EXISTS inventory_w2 PARTITION OF inventory
    FOR VALUES IN ('W2');

-- Archival strategy: Move data older than 1 year to S3 Glacier Deep Archive
-- This will be implemented via scheduled jobs (see archival_jobs.py)