CREATE TABLE products (
  product_id SERIAL PRIMARY KEY,
  name VARCHAR(50),
  stock INT
);

CREATE TABLE sales (
  sale_id SERIAL PRIMARY KEY,
  product_id INT REFERENCES products(product_id),
  quantity INT
);

CREATE OR REPLACE FUNCTION fn_reduce_stock()
	RETURNS TRIGGER AS 
$$
DECLARE
	v_stock INT;
BEGIN
	UPDATE products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER reduce_stock
AFTER INSERT ON sales 
FOR EACH ROW
EXECUTE FUNCTION fn_reduce_stock();

INSERT INTO products (name, stock) VALUES
('Laptop Dell', 15),
('Chuột Logitech', 50),
('Bàn phím cơ Keychron', 30),
('Màn hình Samsung 24 inch', 20),
('Tai nghe Sony WH-1000XM4', 10);

INSERT INTO sales (product_id, quantity) VALUES
(1, 10);
