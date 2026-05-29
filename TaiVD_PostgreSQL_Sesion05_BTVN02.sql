CREATE DATABASE session05;

CREATE SCHEMA BTVN01;

CREATE TABLE products
(
    product_id   SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    category     VARCHAR(100)
);

CREATE TABLE orders
(
    order_id    SERIAL PRIMARY KEY,
    quantity    INT,
    total_price NUMERIC(10, 2),
    product_id  INT,
    CONSTRAINT products_orders FOREIGN KEY (product_id) REFERENCES products (product_id)
);

insert into products(product_name, category)
values ('Laptop Dell', 'Electronics'),
       ('Iphone 15', 'Electronics'),
       ('Bàn học gỗ', 'Furniture'),
       ('Ghế xoay', 'Furniture');

insert into orders(quantity, total_price, product_id)
values (2, 2200, 1),
       (3, 3300, 2),
       (5, 2500, 3),
       (4, 1600, 4),
       (1, 1100, 1);



--1. Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
--Hiển thị: product_name, total_revenue
SELECT p.product_name,
       SUM(o.total_price) AS total_revenue
FROM products p
         JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(o.total_price) = (SELECT MAX(revenue)
                             FROM (SELECT SUM(total_price) AS revenue
                                   FROM orders
                                   GROUP BY product_id) AS subquery);

--2. Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category (dùng JOIN + GROUP BY)
SELECT p.category,
       SUM(o.total_price) AS total_revenue
FROM products p
         JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category;
