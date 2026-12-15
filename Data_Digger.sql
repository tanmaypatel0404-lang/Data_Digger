create database Data_Digger;

use data_digger;
show databases;

-- Customer Table:-
create table customers (
    customerid int primary key,
    name varchar(100),
    email varchar(100),
    address varchar(200)
);

insert into customers
(customerid, name, email, address)
values
(1, 'alice', 'alice@gmail.com', 'valsad'),
(2, 'rahul', 'rahul@gmail.com', 'surat'),
(3, 'priya', 'priya@gmail.com', 'ahmedabad'),
(4, 'amit', 'amit@gmail.com', 'vadodara'),
(5, 'neha', 'neha@gmail.com', 'mumbai');

select *
from customers;

update customers
set address = 'navsari'
where customerid = 2;
select *
from customers
where customerid = 2;

delete from customers
where customerid = 5;
select *
from customers;

select *
from customers
where name = 'alice';

-- Order Table:-
create table orders (
    orderid int primary key,
    customerid int,
    orderdate date,
    totalamount decimal(10,2),

    foreign key (customerid)
        references customers(customerid)
);

insert into orders 
(orderid,customerid,orderdate,totalamount)
values
(201, 1, current_date - interval 5 day, 55000),
(202, 2, current_date - interval 10 day, 18000),
(203, 3, current_date - interval 15 day, 800),
(204, 1, current_date - interval 20 day, 1500),
(205, 4, current_date - interval 40 day, 500);

select *
from orders
where customerid = 1;

update orders
set totalamount = 60000
where orderid = 201;

delete from orders
where orderid = 205;

select *
from orders
where orderdate >= current_date - interval 30 day
    and orderdate <= current_date;

select
    max(totalamount) as highest_amount,
    min(totalamount) as lowest_amount,
    avg(totalamount) as average_amount
from orders;

select *
from orders;

-- Products Table:-
create table products (
    productid int primary key,
    productname varchar(100),
    price decimal(10,2),
    stock int
);

insert into products 
(productid,productname,price,stock)
values
    (101, 'laptop', 55000, 10),
    (102, 'mobile', 18000, 25),
    (103, 'keyboard', 800, 50),
    (104, 'mouse', 500, 40),
    (105, 'headphones', 1500, 0);

select *
from products
order by price desc;

update products
set price = 20000
where productid = 102;

select *
from products
where price between 500 and 2000;

select *
from products
where price = (
    select max(price)
    from products
)
union
select *
from products
where price = (
    select min(price)
    from products
);

delete from products
where stock = 0;

select *
from products;

-- OrderDetails Table:-
create table orderdetails (
    orderdetailid int primary key,
    orderid int,
    productid int,
    quantity int,
    subtotal decimal(10,2),

    foreign key (orderid)
        references orders(orderid),

    foreign key (productid)
        references products(productid)
);

insert into orderdetails 
(orderdetailid,orderid,productid,quantity,subtotal)
values
    (306, 201, 101, 1, 55000),
    (307, 202, 102, 1, 20000),
    (308, 203, 103, 2, 1600),
    (309, 204, 104, 3, 1500),
    (310, 201, 103, 1, 800);

select *
from orderdetails
where orderid = 201;

select
    sum(subtotal) as total_revenue
from orderdetails;

select
    p.productid,
    p.productname,
    sum(od.quantity) as total_quantity

from orderdetails as od

inner join products as p
    on od.productid = p.productid

group by
    p.productid,
    p.productname

order by total_quantity desc

limit 3;

select
    p.productid,
    p.productname,
    count(od.orderdetailid) as total_sales

from products as p

left join orderdetails as od
    on p.productid = od.productid

where p.productid = 101

group by
    p.productid,
    p.productname;

select *
from orderdetails;
