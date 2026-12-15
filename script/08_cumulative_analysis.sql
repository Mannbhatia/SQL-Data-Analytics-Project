/*
===============================================================================
Cumulative Analysis
===============================================================================
Purpose:
    - To calculate running totals or moving averages for key metrics.
    - To track performance over time cumulatively.
    - Useful for growth analysis or identifying long-term trends.

SQL Functions Used:
    - Window Functions: SUM() OVER(), AVG() OVER()
===============================================================================
*/

-- Calculate the total sales per month
-- and the running total that restarts every year

;with monthly_sales as 
(
	select
		datetrunc(month,order_date)  as order_date,
		sum(sales_amount)            as total_sales 
	from gold.fact_sales
	where order_date is not null
	group by datetrunc(month,order_date)
)
select 
	order_date,
	total_sales,
	sum(total_sales) over(partition by year(order_date) order by order_date asc) as running_total_sales 
from monthly_sales

-- Calculate the total sales per year
-- and the running total of sales over time

;with yearly_sales as 
(
	select
		datetrunc(year,order_date)   as order_date,
		sum(sales_amount)            as total_sales,
		avg(price)                   as avg_price
	from gold.fact_sales
	where order_date is not null
	group by datetrunc(year,order_date)
)
select 
	order_date,
	total_sales,
	sum(total_sales)   over(order by order_date asc) as running_total_sales,
	avg(avg_price*1.0) over(order by order_date asc) as moving_avgerage_price
from yearly_sales

