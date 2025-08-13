-- Create category table
CREATE TABLE category (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name varchar(30) UNIQUE NOT NULL,
    description text,
    created_at timestamptz DEFAULT now(),
    updated_at timestamptz DEFAULT now()
);

-- Insert initial categories
INSERT INTO category (name, description)
VALUES
('Electronics', 'Devices, gadgets, and accessories'),
('Clothing', 'Men, women, and kids clothing'),
('Books', 'Printed and digital books');
