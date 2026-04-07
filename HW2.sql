create table inventory(
	product_id serial primary key,
	product_name varchar(100),
	quantity int
);
INSERT INTO inventory (product_name, quantity) VALUES 
('iPhone 15', 10),
('Samsung S24', 5);

CREATE OR REPLACE PROCEDURE check_stock(p_id INT, p_qty INT)
LANGUAGE plpgsql
AS $$
DECLARE
    v_current_qty INT;
BEGIN
    
    SELECT quantity INTO v_current_qty
    FROM inventory
    WHERE product_id = p_id;

    IF v_current_qty < p_qty THEN
        RAISE EXCEPTION 'Không đủ hàng trong kho';
    end if;
END;
$$;

CALL check_stock(1, 3);
CALL check_stock(2, 20);