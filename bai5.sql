CREATE TABLE Sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
    product_id INT,
    sale_date DATE,
    amount NUMERIC(10, 2)
);

INSERT INTO Sales (customer_id, product_id, sale_date, amount) VALUES
(1, 101, '2025-01-01', 500),
(2, 102, '2025-01-15', 1200),
(1, 103, '2025-02-01', 800),
(3, 101, '2025-02-10', 300),
(2, 104, '2025-01-20', 400);

CREATE OR REPLACE PROCEDURE calculate_total_sales(
    start_d DATE,        
    end_d DATE,          
    OUT total_sales NUMERIC  
)
LANGUAGE plpgsql
AS $$
BEGIN
    SELECT SUM(amount) INTO total_sales
    FROM Sales
    WHERE sale_date BETWEEN start_d AND end_d;
END;
$$;

DO $$
DECLARE
    v_total_sales NUMERIC;
    v_start_date DATE := '2025-01-01';
    v_end_date DATE := '2025-01-31';
BEGIN
    CALL calculate_total_sales(v_start_date, v_end_date, v_total_sales);
    RAISE NOTICE 'Tổng doanh thu từ % đến % là: %', v_start_date, v_end_date, v_total_sales;
END;
$$;