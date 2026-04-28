CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE product(
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(200),
    manufacturer VARCHAR(200),
    price DECIMAL(10,2) CHECK(price >= 0),
    quantity INT
);

CREATE TABLE customer(
	customer_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(200),
    email VARCHAR(100),
    phone VARCHAR(200),
    address VARCHAR(200)
    product_id INT,
	CONSTRAINT FOREIGN KEY (product_id) REFERENCES product (product_id)
);

CREATE TABLE orders(
	orders_id INT PRIMARY KEY AUTO_INCREMENT,
    orders_date DATE,
    total DECIMAL(10,2),
    product_id INT,
    CONSTRAINT FOREIGN KEY (product_id) REFERENCES product(product_id)
);

CREATE TABLE orderdetail(
	quantity INT,
    price DECIMAL(10,2) DEFAULT 0 
);

ALTER TABLE orders
ADD note TEXT;


SELECT manufacturer as 'Nha San Xuat' FROM product;
DROP TABLE orderdetail;
DROP TABLE orders;
INSERT INTO product (product_id,product_name,manufacturer,price,quantity)
VALUES (1,'MacBook Air M2','Apple',20000000,2),
	   (2,'Samsung galaxy S22','Samsung',10000000,2),
       (3,'Apple watch','Apple',5000000,1),
       (4,'Laptop','DELL',12000000,1),
       (5,'Iphone 13','Apple',8000000,1);
       
INSERT INTO customer(customer_id,fullname,email,phone,address)
VALUES (1,'Tran Van A','tranvana@gmail.com','0981345678','654 Ho Van Dai'),
	   (2,'Nguyen Thi B','nguyenthib@gmail.com','0999234567','123 Phan Dang Luu'),
       (3,'Quach Xuan C','quachxuanc@gmail.com','0123456789','666 Mai Chi Tho'),
       (4,'Hua Xuan D','huaxuand@gmail.com','0876456378','555 Mai Thi Luu'),
       (5,'Tran Van E','tranvane@gmail.com','','97 Man Thien');

INSERT INTO orders(orders_id,orders_date,total)
VALUES	(1,'28-5-2026',40000000),
		(2,'30-4-2026',20000000),
        (3,'20-5-2026',5000000),
        (4,'29-6-2026',12000000),
        (5,'6-6-2026',8000000);

INSERT INTO orderdetail(quantity,price,product_id)
VALUES (1,12000000,1),
	   (2,20000000,2),
       (1,8000000,1);

UPDATE product 
SET price = price * 0.1
WHERE manufacturer = 'Apple';

DELETE FROM customer WHERE phone = NULL;

SELECT * FROM product
WHERE price >=  10000000 AND price <= 20000000;

SELECT product_name FROM orders
WHERE orders_id = 'DH001';

SELECT * FROM customer
WHERE product_name =  'MacBook Air M2';





       
	