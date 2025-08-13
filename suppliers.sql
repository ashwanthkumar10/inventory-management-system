-- Create supplier table
CREATE TABLE supplier (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    name varchar(50) NOT NULL,
    address text,
    contact varchar(50),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz DEFAULT now(),
    updated_at timestamptz DEFAULT now()
);

-- Insert initial suppliers
INSERT INTO supplier (name, address, contact, is_active)
VALUES
('TechGear Suppliers', '123 Tech Street, Silicon City', 'techgear@example.com', true),
('FashionHub', '45 Fashion Avenue, Style Town', 'fashionhub@example.com', true),
('BookWorld', '78 Library Lane, Readville', 'bookworld@example.com', true);
