 -- SQL Retail Sales Analysis Project
 -- Database; Retail


 -- 1.Create Table

CREATE TABLE retail_sales
(
    transaction_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(15),
	price_per_unit FLOAT,
    quantity INT,
    cogs FLOAT,
    total_sale FLOAT
);


-- 2. View the data

select * from retail_sales;

-- 3. Data Cleaning
-- Check records containing null values

select * from retail_sales
where transaction_id is null;

select * from retail_sales
where sale_date is null;


select * from retail_sales
where transaction_id is null
        or sale_date is null
        or sale_time is null
        OR customer_id IS NULL
	   	OR gender IS NULL
	   	OR age IS NULL
	   	OR category IS NULL
	  	OR quantity IS NULL
	   	OR price_per_unit IS NULL
	   	OR cogs IS NULL
	   	OR total_sale IS NULL;




-- Delete rows containing NULL values or blank strings
-- in text columns


DELETE  
	FROM retail_sales
	WHERE transaction_id IS NULL
		OR sale_date IS NULL
		OR sale_time IS NULL
		OR customer_id IS NULL
	   	OR gender IS NULL
	   	OR age IS NULL
	   	OR category IS NULL
	  	OR quantity IS NULL
	   	OR price_per_unit IS NULL
	   	OR cogs IS NULL
	   	OR total_sale IS NULL;
select * from retail_sales;

-- Replace M with Male and F with Female

update retail_sales
set gender='Female'
where gender='F';


UPDATE retail_sales
SET gender='Male'
WHERE gender='M';


-- 3. DATA ANALYSIS & BUSINESS QUESTIONS

select * from retail_sales;

-- Q1. Retrieve all columns for sales made on November 5, 2022.
select * from retail_sales
where sale_date = '2022-11-05';

-- Q2. Retrieve all transactions where the category is
-- Clothing, quantity sold is greater than 2,
-- and the transaction occurred in November 2022.



select * from retail_sales
where category  ='Clothing'
and quantity > 2
and sale_date >='2022-11-01'
and sale_date <'2022-12-01'
order by quantity;



-- Q3. Calculate total sales revenue and the total number
-- of transactions for each product category.

select category,
sum(total_sale) as net_sale,
count(transaction_id) as total_orders
from retail_sales
group by category;



-- Q4. Find the average age of customers who purchased
-- products from the Beauty category.


select 
round(avg(age),2) as avg_customer_age 
from retail_sales
where category = 'Beauty';


-- Q5. Retrieve all transactions where total sales
-- exceeded 1000.

select  *
from retail_sales
where total_sale >= 1000
order by total_sale;


-- Q6. Calculate the total number of transactions
-- made by each gender in each product category.

select
count(transaction_id) as total_transaction,
gender, category
from retail_sales
group by gender, category;



-- Q7. Calculate total monthly sales for each year
-- and identify the best-selling month in each year.

with monthly_sales as (
select 
extract(year from sale_date) as year,
extract(month from sale_date) as month,
sum(total_sale) as total_sales,
rank() over(partition by extract(year from sale_date) order by sum(total_sale) desc) as rnk
from retail_sales
group by 1,2
)
select * from monthly_sales
where rnk =1;


-- Q8. Identify the top 5 customers based on
-- their highest total sales

select customer_id,
sum(total_sale) as total_sales 
from retail_sales
group by customer_id
order by total_sales desc
limit 5;



-- Q9. Calculate the number of unique customers
-- who purchased products from each category.

select category,
count(distinct customer_id) as unique_customer 
from retail_sales
group by category
order by unique_customer desc;

-- Q10. Categorize transactions into Morning, Afternoon,
-- and Evening shifts and count the orders in each shift.
--
-- Morning: Before 12:00 PM
-- Afternoon: 12:00 PM to before 6:00 PM
-- Evening: 6:00 PM onward


select 
case 
when sale_time<'12:00:00' then 'Morning'
when sale_time<'18:00:00' then 'Afternoon'
else 'Evening'
end as shift,
count(*) as total_orders
from retail_sales
group by shift
order by total_orders desc;

SELECT *, 
	CASE 
		WHEN sale_time<'12:00:00' THEN 'MORNING'
		WHEN sale_time<'18:00:00' THEN 'AFTERNOON'
		ELSE 'EVENING'
		END AS shift
			from retail_sales;
