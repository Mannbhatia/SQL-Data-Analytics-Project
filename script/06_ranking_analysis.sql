/*
===============================================================================
Ranking Analysis
===============================================================================
Purpose:
    - To rank items (e.g., products, customers) based on performance or other metrics.
    - To identify top performers or laggards.

SQL Functions Used:
    - Window Ranking Functions: RANK(), DENSE_RANK(), ROW_NUMBER(), TOP
    - Clauses: GROUP BY, ORDER BY
===============================================================================
*/


-- Which 5 products generate the highest revenue?

select top 5  -- using top
p.product_name,
sum(f.sales_amount) as total_revenue
from gold.fact_sales f
left join gold.dim_products p
on f.product_key = p.product_key
group by p.product_name 
order by total_revenue desc;

--------------

select * from (  -- using dense_rank
select 
p.product_name,
sum(f.sales_amount) as total_revenue,
dense_rank() over(order by sum(f.sales_amount) desc) as ranking 
from gold.fact_sales f
left join gold.dim_products p
on f.product_key = p.product_key
group by p.product_name)t
where ranking <= 5;


-- What are the 5 worst-performing products in terms of sales?

select top 5  -- using top
p.product_name,
sum(f.sales_amount) as total_revenue
from gold.fact_sales f
left join gold.dim_products p
on f.product_key = p.product_key
group by p.product_name 
order by total_revenue;

----------

select * from (  -- using dense_rank
select 
p.product_name,
sum(f.sales_amount) as total_revenue,
dense_rank() over(order by sum(f.sales_amount)) as ranking 
from gold.fact_sales f
left join gold.dim_products p
on f.product_key = p.product_key
group by p.product_name)t
where ranking <= 5;


-- Find the top 10 customers who have generated the highest revenue 

select top 10  -- using top
c.customer_key,
c.first_name,
c.last_name,
sum(s.sales_amount) as highest_revenue
from gold.fact_sales s 
left join gold.dim_customers c
on s.customer_key = c.customer_key
group by 
c.customer_key,
c.first_name,
c.last_name
order by highest_revenue desc;

------------

select * from (  -- using dense_rank
select 
c.customer_key,
c.first_name,
c.last_name,
sum(s.sales_amount) as highest_revenue,
dense_rank() over(order by sum(s.sales_amount) desc) as ranking
from gold.fact_sales s 
left join gold.dim_customers c
on s.customer_key = c.customer_key
group by 
c.customer_key,
c.first_name,
c.last_name 
)t 
where ranking <= 10;

------------

-- Top 3 customers with fewest orders placed 

select top 3  --- using top
c.customer_key,
c.first_name,
c.last_name,
count(distinct f.order_number) order_placed
from gold.fact_sales f
left join gold.dim_customers c
on f.customer_key = c.customer_key
group by 
c.customer_key,
c.first_name,
c.last_name
order by order_placed asc;

---------

select * from (  --- using row_number
select 
c.customer_key,
c.first_name,
c.last_name,
count(distinct f.order_number) order_placed,
row_number() over(order by count(distinct f.order_number) , c.customer_key) as ranking
from gold.fact_sales f
left join gold.dim_customers c
on f.customer_key = c.customer_key
group by 
c.customer_key,
c.first_name,
c.last_name
)t
where ranking <= 3;
 
