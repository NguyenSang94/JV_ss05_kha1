create table products(
   product_id   serial primary key,
   product_name varchar(50),
   category varchar(50)
);

create table orders(
   order_id serial primary key,
   product_id int,
   quantity int,
   total_price decimal(10, 2)
);
INSERT INTO products (product_id, product_name, category)
VALUES
    (1, 'Laptop Dell', 'Electronics'),
    (2, 'IPhone 15', 'Electronics'),
    (3, 'Bàn học gỗ', 'Furniture'),
    (4, 'Ghế xoay', 'Furniture');

INSERT INTO orders (order_id, product_id, quantity, total_price)
VALUES
    (101, 1, 2, 2200),
    (102, 2, 3, 3300),
    (103, 3, 5, 2500),
    (104, 4, 4, 1600),
    (105, 1, 1, 1100);

--1. Viết truy vấn hiển thị tổng doanh thu (SUM(total_price)) và số lượng sản phẩm bán được (SUM(quantity)) cho từng nhóm danh mục (category)
--a. đặt bí danh
select p.category,
       sum(o.total_price) as "total_sales",
       sum(o.quantity) as "total_quantity"
from products p join orders o on p.product_id = o.product_id
group by p.category;
--2.Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000
select p.category, sum(o.total_price) as "total_sales"
from products p join orders o on p.product_id = o.product_id
group by p.category
having sum(o.total_price) > 2000;
--3. Sắp xếp kết quả theo tổng doanh thu giảm dần
select p.category, sum(o.total_price) as "total_sales"
from products p join orders o on p.product_id = o.product_id
group by p.category
order by  sum(o.total_price) desc;

/* kha2*/
--1. Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
-- Hiển thị: product_name, total_revenue
select p1.product_name,
       sum(o1.total_price) as "total_revenue"
from products p1 join orders o1 on p1.product_id = o1.product_id
group by p1.product_name
having sum(o1.total_price) >=ALL (
    select sum(o.total_price)
        from products p join orders o on p.product_id = o.product_id
        group by p.product_name
    );
--2. Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category (dùng JOIN + GROUP BY)
select p.category,
       sum(o.total_price)
from products p join orders o on p.product_id = o.product_id
group by p.category
having sum(o.total_price) >0;
--3. Dùng INTERSECT để tìm ra nhóm category có sản phẩm bán chạy nhất (ở câu 1)
-- cũng nằm trong danh sách nhóm có tổng doanh thu lớn hơn 3000
-- Tập A: category của sản phẩm có doanh thu cao nhất
SELECT p.category
FROM products p
         JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.category
HAVING SUM(o.total_price) = (
    SELECT MAX(product_revenue) FROM (
     SELECT SUM(o2.total_price) AS product_revenue
     FROM orders o2
     GROUP BY o2.product_id
 ) AS revenues
)
INTERSECT
-- Tập B: category có tổng doanh thu > 3000
SELECT p.category
FROM products p
         JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category
HAVING SUM(o.total_price) > 3000;

