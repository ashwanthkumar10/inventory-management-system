-- Trigger: update total_price on insert
CREATE OR REPLACE FUNCTION update_order_total_on_insert()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE order_management
    SET total_price = total_price + (NEW.price_per_item * NEW.quantity),
        updated_at = NOW()
    WHERE id = NEW.order_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_order_total_insert
AFTER INSERT ON order_items
FOR EACH ROW
EXECUTE FUNCTION update_order_total_on_insert();

-- Trigger: reduce product stock on insert
CREATE OR REPLACE FUNCTION reduce_product_stock_on_insert()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE product
    SET stock_quantity = stock_quantity - NEW.quantity,
        updated_at = NOW()
    WHERE id = NEW.product_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_reduce_product_stock
AFTER INSERT ON order_items
FOR EACH ROW
EXECUTE FUNCTION reduce_product_stock_on_insert();
