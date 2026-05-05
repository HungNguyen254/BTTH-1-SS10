create database btth1;
use btth1;
CREATE TABLE customers (
    customerNumber INT PRIMARY KEY,
    customerName VARCHAR(100),
    contactLastName VARCHAR(50),
    contactFirstName VARCHAR(50),
    city VARCHAR(50),
    country VARCHAR(50)
);
INSERT INTO customers VALUES
(1, 'ABC Corp', 'Nguyen', 'An', 'Hanoi', 'Vietnam'),
(2, 'XYZ Ltd', 'Tran', 'Binh', 'Hanoi', 'Vietnam'),
(3, 'DEF Inc', 'Le', 'Cuong', 'HCM', 'Vietnam'),
(4, 'GHI Co', 'Pham', 'Dung', 'Danang', 'Vietnam'),
(5, 'JKL Co', 'Hoang', 'Em', 'Hanoi', 'Vietnam'),
(6, 'MNO Ltd', 'Vu', 'Phuc', 'HCM', 'Vietnam'),
(7, 'PQR Corp', 'Do', 'Giang', 'Hanoi', 'Vietnam'),
(8, 'STU Inc', 'Bui', 'Hanh', 'Danang', 'Vietnam'),
(9, 'VWX Ltd', 'Dang', 'Khanh', 'Hanoi', 'Vietnam'),
(10, 'YYY Corp', 'Nguyen', 'Linh', 'HCM', 'Vietnam');
select * from customers 
where city = 'Hanoi' and contactLastName = 'Nguyen';
create index index_city on customers(city);
create index idx_customer_search on customers(city,contactLastName);
drop index idx_customer_search on customers;