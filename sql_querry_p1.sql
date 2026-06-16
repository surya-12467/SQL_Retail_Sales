drop database sql_project_01;
create database ProjectSql01;
use ProjectSql01;
show tables;
select*from retail_sales;
select COUNT(*) from retail_sales;

SELECT*FROM retail_sales
where ï»¿transactions_id
 is null;
 
 alter table retail_sales
 rename column ï»¿transactions_id to transaction_id;
 
 select * from retail_sales
 where transaction_id	is null
			or  sale_date is null 
            or sale_time is null 
            or customer_id is null 
            or gender is null 
            or age is null 
            or category is null 
            or quantiy is null 
            or price_per_unit is null 
            or cogs	is null 
            or total_sale is null ;
            
-- Data exploration 

-- how many sales we have ?
select count(*) as total_sales from retail_sales;

-- how many customers we have ? 
SELECT count(customer_id) as total_sales from retail_sales;

-- 1).Write a SQL query to retrieve all columns for sales made on '2022-11-05:

SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';

-- 2).Write a SQL query to retrieve all transactions where the category is 'Clothing' and 
-- the quantity sold is more than 4 in the month of Nov-2022:

SELECT *
FROM retail_sales
WHERE category = 'Clothing'
  AND quantiy >=4
  AND MONTH(sale_date) = 11
  AND YEAR(sale_date) = 2022;
  
-- Write a SQL query to calculate the total sales (total_sale) for each category.:

SELECT 
    category,
    SUM(total_sale) as net_sale,
    COUNT(*) as total_orders
FROM retail_sales
GROUP BY 1;

-- 4).Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:

select 
round(avg(age),2) as net_age  
from retail_sales
where category = "Beauty";

-- 5) Write a SQL query to find all transactions where the total_sale is greater than 1000.:
select 
*
from retail_sales
where total_sale >1000;

 -- 6).Write a SQL query to find the total number of transactions (transaction_id) 
 -- made by each gender in each category.:
select 
category,
gender ,
COUNT(*) as total -- for total count of m/f
from retail_sales 
group by category,
	gender  
order by 1; -- for sequencing 
 
 -- 7).Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:
SELECT 
       year,
       month,
    avg_sale
FROM 
(    
SELECT 
    EXTRACT(YEAR FROM sale_date) as year,
    EXTRACT(MONTH FROM sale_date) as month,
    AVG(total_sale) as avg_sale,
    RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) as rank
FROM retail_sales
GROUP BY 1, 2
) as t1
WHERE rank = 1;


-- 8). Write a SQL query to find the top 5 customers based on the highest total sales **:

SELECT 
    customer_id,
    SUM(total_sale) as total_sales
FROM retail_sales
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5;

-- 9).Write a SQL query to find the number of unique customers who purchased items from each category.:

SELECT 
    category,    
    COUNT(DISTINCT customer_id) as cnt_unique_cs
FROM retail_sales
GROUP BY category;

-- 10).Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):

WITH hourly_sale
AS
(
SELECT *,
    CASE
        WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END as shift
FROM retail_sales
)
SELECT 
    shift,
    COUNT(*) as total_orders    
FROM hourly_sale
GROUP BY shift;