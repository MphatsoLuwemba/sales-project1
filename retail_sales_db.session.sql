CREATE TABLE retail_sale (
    transactions_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(20),
    age INT,
    category VARCHAR(50),
    quantiy INT,
    price_per_unit NUMERIC,
    cogs NUMERIC,
    total_sale NUMERIC
);

select * from retail_sale;

-- count the number of rows in the retail_sale table
select  
count(*)
from retail_sale;
 -- checking for null values in the quantiy column
select *
    from retail_sale
    where quantiy is NULL;  


Delete from retail_sale
where quantiy is NULL;

--how many sale do we have
select count(*) as total_sales
from retail_sale;

--how many unique customers do we have
select count(distinct customer_id) 
from retail_sale;
--- showing the unique categories in the retail_sale table
select distinct category
from retail_sale;

-- how man sale we done on 2022-11-05
select count(*) as sales_on_2022_11_05
from retail_sale
where sale_date = '2022-11-05';

--selecting clothing category sales with quantity greater than or equal to 4 in November 2022
select *
from retail_sale
where category = 'Clothing' and quantiy >= 4
and TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
;

-- total sales amount by category
select 
category,
sum(total_sale) as total_sales_amount
from retail_sale
GROUP BY category;


--average age of customers in the Beauty category
SELECT
Round (avg(age), 2) as average_age
from retail_sale
where category='Beauty';


-- total sales greater than 1000
SELECT *
from retail_sale
where total_sale > 1000;

-- total transactions by category and gender
select
category,
gender,
count (transactions_id) as total_transactions
from retail_sale
group BY category, gender
order by category;


-- average total sale by month and year and month with the highest average total sale for each year
SELECT *
from (
SELECT
extract(year from sale_date) as sale_year,
extract(month from sale_date) as sale_month,
Round (avg(total_sale),2) as average_total_sale,
rank () over (PARTITION BY 
extract (YEAR from sale_date) ORDER BY 
avg(total_sale) desc)
from retail_sale
group by 1,2) as t1
where rank = 1
order by sale_year, sale_month;

-- top 5 customers with the highest total sales
Select 
customer_id,
sum(total_sale) as total_sales
from retail_sale
group by customer_id
order by total_sales desc
limit 5;

-- total number of unique customers by category
select 
count(distinct customer_id) as customer_id,
category
from retail_sale
group by category;


-- total transactions by time of day
with hourly_sales as (
select *,
case
when extract (hour from sale_time) <12 then 'Morning'
when extract (hour from sale_time) between 12 and 17 then 'Afternoon'
else 'Evening'
end as time_of_day,
count (*) as total_transactions
 from retail_sale
 GROUP BY 1)
select time_of_day,
count(transactions_id)
from hourly_sales
group by time_of_day;

--- end of project
