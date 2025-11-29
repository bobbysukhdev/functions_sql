SELECT * FROM public.electronics

CREATE OR REPLACE FUNCTION calculate_total_sales()
RETURNS DECIMAL AS $$
BEGIN
    RETURN (SELECT SUM(amount) FROM electronics);
END;
$$ LANGUAGE plpgsql;


SELECT calculate_total_sales() AS total_sales;
