-- Create enum type for order status
CREATE TYPE status AS ENUM ('ordered', 'shipped', 'delivered');

-- Create order_management table
CREATE TABLE order_management(
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_name varchar(30) NOT NULL,
    total_price numeric(10,2) NOT NULL DEFAULT 0,
    order_date timestamptz NOT NULL,
    order_status status NOT NULL DEFAULT 'ordered',
    created_at timestamptz DEFAULT now(),
    updated_at timestamptz DEFAULT now()
);

-- Sample orders
INSERT INTO order_management (customer_name, order_date)
VALUES
('Alice', NOW()),
('Bob', NOW()),
('Charlie', NOW());

-- Create order_items table
CREATE TABLE order_items(
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id uuid NOT NULL REFERENCES order_management(id),
    product_id uuid NOT NULL REFERENCES product(id),
    price_per_item integer NOT NULL,
    quantity integer NOT NULL,
    created_at timestamptz DEFAULT now(),
    updated_at timestamptz DEFAULT now()
);
