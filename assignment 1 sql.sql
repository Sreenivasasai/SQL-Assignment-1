-- 1. List the number of customers in each country.  
select * from customers;
select count(*) AS customer, country from customers 
group by country
order by customer DESC;

-- 2. Find the total payments received per customer.  
select * from customer;
select customerNumber,count(*) AS total_payments_Received from payments
group by customerNumber;

-- 3. Show the average credit limit per country.  
select country, AVG(creditLimit) as avg_creditLimit from customers
group by country;

-- 4. Count how many employees report to each manager.  
select * from employees;
select reportsTo, count(*) as no_of_employees from employees
group by reportsTo;

-- 5. Find the total quantity ordered for each product.
select * from orderdetails;
SELECT  productCode, sum(quantityOrdered) as total_quantity from orderdetails
group by productCode;

-- 6. Show the maximum payment amount received from each customer. 
 select * from payments;
 select customerNumber, MAX(amount) as maximum_amt from payments
 GROUP BY customerNumber;
 
 
-- 7.Find the minimum order date for each customer
SELECT * FROM orders;
select customerNumber, min(orderDate) as minimum_order from orders
GROUP BY customerNumber; 

-- 9.List the total sales per product line
select * FROM products;
select productLine, SUM(MSRP) as total_sales from products
group by productLine;

-- 10. Show the number of orders placed per year.
select * from orders;
select year(orderDate) as years ,count(*) as no_of_order from orders
group by years;