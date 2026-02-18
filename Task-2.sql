create table customers(customer_id serial primary key,customer_name varchar,city varchar,
phone_number bigint,email varchar,	registration_date date)

create table orders(order_id serial primary key,customer_id int references customers(customer_id)
,order_date date,order_amount int,
delivery_city varchar,payment_mode varchar)
drop table orders

create table products(product_id serial primary key,product_name varchar,category varchar,
price int,stock_quantity int,supplier_name varchar,supplier_city varchar,supply_date date)

create table order_items(order_item_id serial primary key,order_id int references orders(order_id)
,product_id int references products(product_id),quantity int,total_price int)
drop table order_items
copy customers from'D:\Task2 data\Table.1--customers.csv' delimiter ',' csv header
copy orders from'D:\Task2 data\Table.2--orders.csv' delimiter ',' csv header
copy products from'D:\Task2 data\Table.3--products.csv' delimiter ',' csv header
copy order_items from'D:\Task2 data\Table.4--order_items.csv' delimiter ',' csv header

-------------------------JOINS--------------------------------
-- Task 1: 
-- Retrieve the customer_name, city, and order_date for each customer who 
-- placed an order in 2023 by joining the customers and orders tables.
select customer_name, city, order_date 
from customers c inner join orders o
on c.customer_id = o.customer_id where EXTRACT( YEAR FROM order_date) =2023

2:-- Get a list of all products (with product_name, category, and total_price) 
-- ordered by customers living in Mumbai, by joining the customers, orders, 
-- order_items, and products tables.
select product_name,category,total_price 
from customers c inner join orders o on c.customer_id = o.customer_id
join order_items oi on oi.order_id = o.order_id
join products p on p.product_id = oi.product_id 
where c.city='Mumbai'

-- Task 3: 
-- Find all orders where customers paid using 'Credit Card' and display the 
-- customer_name, order_date, and total_price by joining the customers, 
-- orders, and order_items tables.
select customer_name,order_date,total_price
from customers c join orders o on c.customer_id = o.customer_id
join order_items oi on oi.order_id = o.order_id
where o.payment_mode ='Credit Card'

-- Display the product_name, category, and the total_price for all products 
-- ordered in the first half of 2023 (January - June) by joining the orders, 
-- order_items, and products tables.
select product_name,category,total_price from orders o join order_items oi 
on o.order_id = oi.order_id
join products p on p.product_id = oi.product_id
where o.order_date between '2023-01-01' AND '2023-06-30'

-- Task 5: 
-- Show the total number of products ordered by each customer, displaying 
-- customer_name and total products ordered, using joins between 
-- customers, orders, and order_items.

select customer_name, SUM(oi.quantity) from customers c join orders o 
on c.customer_id = o.customer_id
join order_items oi on oi.order_id = o.order_id group by customer_name 





----------------------DISTINCT---------------------------------
-- Get a distinct list of cities where customers are located. 
select distinct city from customers
-- Retrieve distinct supplier_name from the products table
select supplier_name from products
-- Find distinct payment methods used in the orders table.
select distinct payment_mode from orders 
-- List all distinct product categories that have been ordered.
select distinct category from products
--Find distinct cities from which suppliers supply products by querying the products table.
select distinct supplier_city from products

---------------------ORDER BY----------------------------------
-- List all customers sorted by customer_name in ascending order.
select * from customers order by customer_name asc
-- Display all orders sorted by total_price in descending order.
select * from order_items order by total_price desc
--Retrieve a list of products sorted by price in ascending order and then by category in descending order.
select * from products order by price asc , category desc
--Sort all orders by order_date in descending order and display the order_id, customer_id, and order_date. 
select order_id, customer_id,order_date from orders order by order_date desc
-- Get the list of cities where orders were placed, sorted in alphabetical order, 
-- and display the total number of orders placed in each city.
select delivery_city,count(order_id) as total_orders from orders group by delivery_city order by delivery_city asc

------------------------4. LIMIT & OFFSET----------------------
--Retrieve the first 10 rows from the customers table ordered by customer_name.
select * from customers order by customer_name  asc limit 10
--Display the top 5 most expensive products (sorted by price in descending order).
select * from products order by price desc limit 5
--Get the orders for the 11th to 20th customers (using OFFSET and LIMIT), sorted by customer_id.
select * from orders order by customer_id asc offset 10 limit 10
--List the first 5 orders placed in 2023, displaying order_id, order_date, and customer_id.
select order_id, order_date,customer_id from orders
where order_date between '2023-01-01' and '2023-12-31' order by order_date asc limit 5
--Fetch the next 10 distinct cities where orders were placed, using LIMIT and OFFSET.
select distinct delivery_city from orders order by delivery_city asc offset 10 limit 10

------------------------AGGREGATE FUNCTIONS----------------------
-- Calculate the total number of orders placed by all customers.
select count(*)  as total_orders from orders 
-- Find the total revenue generated from orders paid via 'UPI' from the orders table
select sum(order_amount) as total_upi_revenue from orders where payment_mode ='UPI'
-- Get the average price of all products in the products table. 
select avg(price) from products
-- Find the maximum and minimum total price of orders placed in 2023. 
select max(order_amount) as max_order from orders where order_date between '2023-01-01' and '2023-12-31'
select min(order_amount) as max_order from orders where order_date between '2023-01-01' and '2023-12-31'
-- Calculate the total quantity of products ordered for each product_id using the order_items table.
select product_id, sum(quantity) as total_quantity from order_items group by product_id


---------------------------6. SET OPERATIONS --------------------
--Get the list of customers who have placed orders in both 2022 and 2023 (use INTERSECT).
select customer_id from orders where extract(year from o.order_date)=2022
INTERSECT
select customer_id from orders where extract(year from o.order_date) =2023

-- Find the products that were ordered in 2022 but not in 2023 (use EXCEPT).
select product_name from products where extract (year from order_date) = 2022
except
select product_name from products where extract (year from order_date) = 2023

--Display the list of supplier_city from the products table that do not match any customer_city in the customers table (use EXCEPT).
select distinct supplier_city from products
except
select distinct city from customers

--Show a combined list of supplier_city from products and city from customers (use UNION).
select supplier_city from products
union
select city from customers
  