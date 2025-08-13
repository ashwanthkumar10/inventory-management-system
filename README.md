# E-Commerce Inventory Management System

---

## 1. Project Overview

This project is an inventory management backend system for a small e-commerce business.  
It manages products, suppliers, categories, and customer orders. The system provides a robust relational database design and supports all essential operations for product inventory and order processing.

---

## 2. Functional Requirements

### 2.1 Product Management

- Add new products with details: name, description, price, category, supplier, and stock quantity.
- Update product information and stock levels.
- Delete discontinued products (soft delete preferred, i.e., mark as inactive).
- List all products with filtering options by category and supplier.
- Track stock levels and provide alerts or flags when stock is low (e.g., less than 10 units).

### 2.2 Category Management

- Create, update, delete product categories.
- Categories should have a name and optional description.
- Products must belong to exactly one category.

### 2.3 Supplier Management

- Add, edit, remove suppliers.
- Store supplier contact information and address.
- Each product is linked to a single supplier.

### 2.4 Order Management

- Create customer orders with multiple products and quantities.
- Calculate total order amount based on product prices.
- Reduce stock quantity automatically when orders are placed.
- Track order date and status (e.g., pending, shipped, completed, cancelled).
- List order history with details for each order (items, quantities, price).

---

## 3. Non-Functional Requirements

- Use PostgreSQL as the database engine.
- Follow relational database best practices and normalization rules.
- Enforce data integrity using foreign keys and appropriate constraints.
- Include `created_at` and `updated_at` timestamps on all main tables.
- Support soft deletion on critical tables (e.g., products, suppliers) where appropriate.
- Design the schema for scalability (e.g., indexing frequently queried fields).

---

## 4. Database Schema (High Level)

| Table Name    | Key Fields / Notes |
|---------------|------------------|
| `products`    | id (PK), name, description, price, category_id, supplier_id, stock_quantity, created_at, updated_at, is_active (bool) |
| `categories`  | id (PK), name, description |
| `suppliers`   | id (PK), name, contact_info, address, is_active (bool) |
| `orders`      | id (PK), order_date, customer_name, total_amount, status, created_at, updated_at |
| `order_items` | id (PK), order_id (FK), product_id (FK), quantity, price_each |

---

## 5. Sample Use Cases

- Admin adds a new product **"Wireless Mouse"** under category **"Electronics"** supplied by **"ABC Suppliers"** with 100 units in stock.
- Customer places an order for 2 Wireless Mice and 1 Keyboard. Stock for these products is automatically updated.
- Admin views products filtered by supplier **"ABC Suppliers"** to check inventory.
- When stock of a product drops below 10, the system flags it for restocking.

---

## 6. Constraints and Validations

- Product price and stock quantity must be non-negative numbers.
- Category and supplier IDs in products must reference existing entries.
- Orders cannot be placed if ordered quantity exceeds available stock.
- Customer name in orders is required.
- Status field in orders can only be one of: `pending`, `shipped`, `completed`, `cancelled`.

---

## 7. Future Considerations (beyond MVP)

- Add user authentication and roles (admin, customer).
- Support soft deletion with audit logs.
- Implement product images and multi-category support.
- Add payment tracking and shipment details.
