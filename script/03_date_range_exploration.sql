/*
===============================================================================
Date Range Exploration
===============================================================================
Purpose:
    - To determine the temporal boundaries of key data points.
    - To understand the range of historical data.

SQL Functions Used:
    - MIN(), MAX(), DATEDIFF()
===============================================================================
*/


-- Find the data of the first and last order
select 
min(order_date) as first_order,
max(order_date) as last_order,
datediff(month,min(order_date),max(order_date)) as total_months
from gold.fact_sales

-- Find the youngest and the oldest customer 

select 
min(birthdate) as oldest_customer,
datediff(year,min(birthdate),getdate()) as oldest_age,
max(birthdate) as youngest_customer,
datediff(year,max(birthdate),getdate()) as youngest_age
from gold.dim_customers

