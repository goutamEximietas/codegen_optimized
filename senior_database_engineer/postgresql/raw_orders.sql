-- PostgreSQL schema for raw_orders staging table and transactional order data
-- Using UUID v4 as primary keys

-- Enable uuid-ossp extension for UUID generation
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- raw_orders staging table
CREATE TABLE IF NOT EXISTS raw_orders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_data JSONB NOT NULL,
    received_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- transactional orders table
CREATE TABLE IF NOT EXISTS orders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    customer_id UUID NOT NULL,
    order_status VARCHAR(50) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Sample insert statement
-- INSERT INTO raw_orders (order_data) VALUES ('{"order_id": "12345", "items": [{"product_id": "abc", "quantity": 2}]}');

-- Index on orders created_at for query performance
CREATE INDEX IF NOT EXISTS idx_orders_created_at ON orders (created_at);

-- Trigger to update updated_at on orders
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
   NEW.updated_at = NOW();
   RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER trg_update_updated_at
BEFORE UPDATE ON orders
FOR EACH ROW
EXECUTE PROCEDURE update_updated_at_column();
