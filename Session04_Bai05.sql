drop database if exists ex5;
create database ex5;
use ex5;


create table orders(
	order_id int primary key,
    customer_id int not null,
    total_amount decimal(10,2) not null,
    order_date date not null,
    status_ord ENUM('pending', 'completed', 'cancelled')

)ENGINE=InnoDB;

insert into orders (order_id, customer_id, total_amount, order_date, status_ord)
values (6, 2, 1800000.00, '2024-12-22', 'completed'),
(7, 3, 950000.00,  '2024-12-23', 'pending'),
(8, 5, 4200000.00, '2024-12-24', 'completed'),
(9, 1, 1300000.00, '2024-12-25', 'cancelled'),
(10, 4, 2750000.00, '2024-12-26', 'completed'),
(11, 2, 890000.00,  '2024-12-27', 'pending'),
(12, 3, 3600000.00, '2024-12-28', 'completed'),
(13, 5, 2100000.00, '2024-12-29', 'completed'),
(14, 1, 750000.00,  '2024-12-30', 'cancelled'),
(15, 4, 1990000.00, '2024-12-31', 'pending'),
(16, 2, 4100000.00, '2025-01-01', 'completed'),
(17, 3, 1600000.00, '2025-01-02', 'pending'),
(18, 5, 980000.00,  '2025-01-03', 'completed'),
(19, 1, 2250000.00, '2025-01-04', 'completed'),
(20, 4, 540000.00,  '2025-01-05', 'cancelled'),
(21, 2, 3000000.00, '2025-01-06', 'completed'),
(22, 3, 1450000.00, '2025-01-07', 'pending'),
(23, 5, 3700000.00, '2025-01-08', 'completed'),
(24, 1, 860000.00,  '2025-01-09', 'pending'),
(25, 4, 4200000.00, '2025-01-10', 'completed'),
(26, 2, 1250000.00, '2025-01-11', 'cancelled'),
(27, 3, 2950000.00, '2025-01-12', 'completed'),
(28, 5, 1750000.00, '2025-01-13', 'pending'),
(29, 1, 5100000.00, '2025-01-14', 'completed'),
(30, 4, 690000.00,  '2025-01-15', 'cancelled');


select * from orders order by order_date desc limit 5;

select * from orders order by order_date desc limit 5 offset 5;

select * from orders order by order_date desc limit 5 offset 10;

select * from orders where status_ord <> 'cancelled';