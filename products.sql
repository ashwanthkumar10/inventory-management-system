-- Create product table
CREATE TABLE product (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name varchar(50) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    stock_quantity integer NOT NULL,
    supplier_id uuid NOT NULL REFERENCES supplier(id),
    category_id uuid NOT NULL REFERENCES category(id),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz DEFAULT now(),
    updated_at timestamptz DEFAULT now()
);

-- Ensure non-negative values
ALTER TABLE product
ADD CONSTRAINT check_price_non_negative CHECK (price >= 0);

ALTER TABLE product
ADD CONSTRAINT check_stock_non_negative CHECK (stock_quantity >= 0);

-- Sample products
INSERT INTO product (name, description, price, stock_quantity, supplier_id, category_id, is_active)
VALUES
('Wireless Earbuds', 'Bluetooth 5.2 noise-cancelling earbuds with charging case', 2999.00, 150, 'bdfe2945-d6d6-4a2d-9f08-51a6f032ad26', 'f67e4d15-8a7c-49f1-9d34-181e3d1149cd', true),
('Smartphone X10', '6.5-inch AMOLED display with triple camera setup', 24999.00, 80, 'bdfe2945-d6d6-4a2d-9f08-51a6f032ad26', 'f67e4d15-8a7c-49f1-9d34-181e3d1149cd', true),
('Smartwatch Z3', 'Fitness tracking smartwatch with heart rate monitor', 4999.00, 120, 'bdfe2945-d6d6-4a2d-9f08-51a6f032ad26', 'f67e4d15-8a7c-49f1-9d34-181e3d1149cd', true);
