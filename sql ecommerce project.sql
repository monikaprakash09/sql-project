create database ecommerce;
use ecommerce;
create table customers(customer_id int primary key,c_name varchar(40), city varchar(50),signup_date date);
select*from customers;
insert into customers
values(6,"kumaresh","veliyanai","2025-12-01");
 create table products(product_id int primary key,p_name varchar(40),category varchar(50),price decimal(7,1));
 select*from products;
 insert into products
 values(6,"shoe","fashion",5000.5);
 create table orders
 (order_id int primary key,customer_id int,order_date date,foreign key(customer_id) references customers(customer_id));
 select*from orders;
 insert into orders
 values(106,6,"2026-05-21");
 create table order_items
 (order_item_id int primary key,order_id int,product_id int,quantity int,foreign key(order_id)references orders(order_id),foreign key(product_id) references products(product_id));
 select*from order_items;
 insert into order_items
 values(006,106,6,4);
 
 select sum(p.price*oi.quantity) as total_revenue
 from order_items oi
 join products p on oi.product_id = p.product_id;
 
 select p.p_name,sum(oi.quantity) as total_sold from order_items oi
 join products p on oi.product_id = p.product_id
 group by p.p_name
 order by total_sold desc;
 
 
select month(o.order_date) as month,sum(p.price*oi.quantity) as revenue
from orders o 
join order_items oi on o.order_id = oi.order_id
join products p on oi.product_id = p.product_id
group by month(o.order_date);

