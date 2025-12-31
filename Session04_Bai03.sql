drop database if exists ex3;
create database ex3;
use ex3;


create table orders(
	order_id int primary key,
    customer_id int not null,
    total_amount decimal(10,2) not null,
    order_date date not null,
    status_ord ENUM('pending', 'completed', 'cancelled')

)ENGINE=InnoDB;

insert into orders (order_id, customer_id, total_amount, order_date, status_ord)
values (1, 1, 2500000.00, '2024-12-01', 'completed'),
(2, 2, 1500000.00, '2024-12-05', 'pending'),
(3, 3, 3200000.50, '2024-12-10', 'completed'),
(4, 1, 500000.00,  '2024-12-15', 'cancelled'),
(5, 4, 2100000.00, '2024-12-20', 'pending');

select * from orders where status_ord ='completed';

select * from orders where total_amount >5000000;

select * from orders order by order_date limit 5;

select * from orders where status_ord='completed' order by total_amount desc;