drop database if exists ex2;
create database ex2;
use ex2;


create table customers(
	customer_id int primary key,
    full_name varchar(255) not null,
    email varchar(255) not null unique,
    city varchar(255) not null,
    status_cus ENUM('active','inactive') 
    
)ENGINE=InnoDB;

insert into customers(customer_id, full_name, email, city, status_cus)
values(1, 'Nguyen Van An', 'an.nguyen@gmail.com', 'Ha Noi', 'active'),
(2, 'Tran Thi Binh', 'binh.tran@gmail.com', 'Hai Phong', 'active'),
(3, 'Le Minh Chau', 'chau.le@gmail.com', 'Da Nang', 'inactive'),
(4, 'Pham Quang Dung', 'dung.pham@gmail.com', 'Ho Chi Minh', 'active'),
(5, 'Hoang Thi Mai', 'mai.hoang@gmail.com', 'Can Tho', 'inactive');

select * from customers;

select * from customers where city='Ho Chi Minh';

select * from customers where status_cus='active' and city='Ha Noi';

select * from customers order by substring_index(full_name, ' ', -1) ASC, full_name ASC;