drop database if exists ex1;
create database ex1;
use ex1;

create table products(
	product_id int primary key,
    product_name varchar(25) not null,
    price decimal(10,2) not null,
    stock int not null,
    status_product ENUM('active','inactive') 

)ENGINE=InnoDB;

insert into products(product_id, product_name, price, stock, status_product)
values(1, 'Laptop Dell', 1500.00, 10, 'active'),
(2, 'Chuột Logitech', 25.50, 50, 'active'),
(3, 'Bàn phím cơ', 75.99, 30, 'active'),
(4, 'Tai nghe Sony', 120.00, 0, 'inactive'),
(5, 'Màn hình Samsung', 299.99, 15, 'active');

select * from products;

select * from products where status_product='active';

select * from products where price>1000000;

select * from products where status_product='active' order by price ASC;