create database task;
use task;
CREATE TABLE data1 (
    orderid INT PRIMARY KEY,
    customer_name VARCHAR(100),
    location VARCHAR(100),
    category VARCHAR(50),
    unitprice INT,
    quantity INT,
    sales INT
);
INSERT INTO data1 (orderid, customer_name, location, category, unitprice, quantity, sales) VALUES
(1, 'Sarah Lee', 'Mexico City', 'Electronics', 150, 1, 150),
(2, 'Michael Wong', 'Toronto', 'Furniture', 300, 1, 300),
(3, 'Emily Davis', 'San Francisco', 'Furniture', 150, 3, 450),
(4, 'David Kim', 'Vancouver', 'Clothing', 50, 5, 250),
(5, 'Sophia Patel', 'Tokyo', 'Electronics', 250, 2, 500),
(6, 'Liam Nguyen', 'Mexico City', 'Furniture', 400, 1, 400),
(7, 'Isabella Rossi', 'Toronto', 'Clothing', 75, 3, 225),
(8, 'Ethan Müller', 'San Francisco', 'Electronics', 180, 2, 360),
(9, 'Olivia Sato', 'Vancouver', 'Furniture', 350, 1, 350),
(10, 'Noah Dupont', 'Tokyo', 'Clothing', 60, 4, 240),
(11, 'Emma Hernandez', 'Mexico City', 'Electronics', 220, 2, 440),
(12, 'Jacob Kowalski', 'Toronto', 'Furniture', 280, 2, 560),
(13, 'Ava Morales', 'San Francisco', 'Clothing', 55, 5, 275),
(14, 'William Tanaka', 'Vancouver', 'Electronics', 190, 3, 57),
(15, 'Mia Dupuis', 'Tokyo', 'Furniture', 320, 1, 320),
(16, 'Alexander Ivanov', 'Mexico City', 'Clothing', 65, 4, 260),
(17, 'Isabella Garcia', 'Toronto', 'Electronics', 230, 2, 460),
(18, 'Daniel Moreno', 'San Francisco', 'Furniture', 290, 2, 580),
(19, 'Sophia Nguyen', 'Vancouver', 'Clothing', 70, 3, 210),
(20, 'John Smith', 'Tokyo', 'Electronics', 200, 2, 400);
insert into data1 values (21,'gowtham','Australia','Laptop',98,1,105);
select * from data1;

-- 1. Find categories where total sales are greater than 1000.
select category,sum(sales) as TOTAL_SALE
from data1 group by category having sum(sales)>1000;

-- 2. Find locations where the total quantity sold is greater than 5.
select location,sum(quantity) as TOTAL_QUAN
from data1 group by location having sum(quantity)>5;

-- 3. Display categories where the average sales are greater than 300.
select category,avg(sales) as AVG_SALES
from data1 group by category having avg(sales)>300;

-- 4. Find locations having more than 3 orders.
select location, count(orderid) as TOTAL_ORDERS
from data1 group by location having count(orderid) > 3;

-- 5. Display categories where the maximum unit price is greater than 250.
select category,max(unitprice) as MAX_UNITPRICE
from data1 group by category having max(unitprice)>250;

-- 6. Find locations where total sales are less than 1500.
select location,sum(sales) as TOTAL_SALES
from data1 group by location having sum(sales) < 1500;

-- 7. Display categories where the minimum sales are greater than 200.
select category,min(sales) as MIN_SALES
from data1 group by category having min(sales)>200;

-- 8. Find locations where total sales are greater than 1000 and the number of orders is greater than 3.
select location,sum(sales) AS TOTAL_SALES,count(orderid) as TOTAL_ORDERS
from data1 group by location having sum(sales) > 1000 and count(orderid) > 3;

-- 9. Find categories where the average unit price is greater than 150 and total quantity is greater than 5.
select category,avg(unitprice) as AVG_UNITPRICE,sum(quantity) as TOTAL_QUANTITY
from data1 group by category having avg(unitprice)>150 and sum(quantity)>5;

-- 10. Find locations where the total sales are greater than 1000 and average sales are greater than 250.
select location,sum(sales) as TOTAL_SALES,avg(sales) as AVG_SALES
from data1 group by location having sum(sales)>1000 and avg(sales)>250;

-- 11. Find categories having more than 2 orders and total sales greater than 1000.
select category,count(orderid) as COUNT_ORDER,sum(sales) as TOTAL_SALES
from data1 group by category having count(orderid)>2 and sum(sales)>1000;

-- 12. Find locations where the maximum sales are greater than 500 and minimum sales are less than 200.
select location,max(sales) as MAX_SALES,min(sales) as MIN_SALES
from data1 group by location having max(sales)>500 and min(sales)<200;

-- 13. Find categories where total quantity is greater than 5, average sales are greater than 300, and the number of orders is greater than 3.
select category,sum(quantity) as TOTAL_QUANTITY,avg(sales) as AVG_SALES,count(orderid) as COUNT_ORDERID
from data1 group by category having sum(quantity)>5 and avg(sales)>300 and count(orderid)>3;

-- 14. Find the maximum sales in each category.
select category,max(sales) as MAX_SALES
from data1 group by category;

-- 15. Find the minimum unit price in each location.
select location,min(unitprice) as MIN_UNITPRICE
from data1 group by location;




