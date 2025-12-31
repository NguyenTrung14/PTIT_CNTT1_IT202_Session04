drop database if exists ex6;
create database ex6;
use ex6;

create table products(
	product_id int primary key,
    product_name varchar(25) not null,
    price decimal(10,2) not null,
    stock int not null,
    status_product ENUM('active','inactive'),
    sold_quantity int not null

)ENGINE=InnoDB;

insert into products(product_id, product_name, price, stock, status_product, sold_quantity)
values(1, 'Laptop Dell', 1500.00, 10, 'active', 5),
(2, 'Chuột Logitech', 25.50, 50, 'active', 20),
(3, 'Bàn phím cơ', 75.99, 30, 'active', 12),
(4, 'Tai nghe Sony', 120.00, 0, 'inactive', 25),
(5, 'Màn hình Samsung', 299.99, 15, 'active', 8),
(6, 'iPhone 15', 999.99, 20, 'active', 15),
(7, 'Samsung Galaxy S23', 899.99, 18, 'active', 10),
(8, 'iPad Air', 699.00, 12, 'active', 7),
(9, 'Apple Watch', 399.99, 25, 'active', 14),
(10, 'Loa JBL', 149.99, 40, 'active', 22),
(11, 'Chuột Gaming', 45.00, 35, 'active', 18),
(12, 'Bàn phím Logitech', 89.99, 28, 'active', 16),
(13, 'Webcam HD', 59.99, 0, 'inactive', 30),
(14, 'Ổ cứng SSD 1TB', 129.99, 22, 'active', 11),
(15, 'Tai nghe Bluetooth', 79.99, 0, 'inactive', 27);

select * from products 
where status_product ='active' and price between 1000000 and 3000000 
order by price asc
limit 10;


select * from products 
where status_product ='active' and price between 1000000 and 3000000 
order by price asc
limit 10
offset 10;

