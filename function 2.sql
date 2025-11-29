SELECT * FROM public.electronics
ORDER BY order_id ASC 

CREATE OR REPLACE FUNCTION get_product_total_sales(product_name VARCHAR)
RETURNS DECIMAL AS $$
DECLARE
    total_amount DECIMAL;
BEGIN
    SELECT SUM(amount) INTO total_amount
    FROM electronics
    WHERE product = product_name;
    
    RETURN COALESCE(total_amount, 0);
END;
$$ LANGUAGE plpgsql;

SELECT get_product_total_sales('Mouse') AS total_mouse_sales;