/*
===============================================================================
Performance Analysis (Year-over-Year, Month-over-Month)
===============================================================================
Purpose:
    - To measure the performance of products, customers, or regions over time.
    - For benchmarking and identifying high-performing entities.
    - To track yearly trends and growth.

SQL Functions Used:
    - LAG(): Accesses data from previous rows.
    - AVG() OVER(): Computes average values within partitions.
    - CASE: Defines conditional logic for trend analysis.
===============================================================================
*/

/* Analyze the yearly performance of products by comparing their sales
to both the average sales performance of the product and the previous year's sales */

;with yearly_product_sales as 
(
	select 
		year(f.order_date)   as order_year,
		p.product_name,
		sum(f.sales_amount)   as current_sales
	from gold.fact_sales f
	left join gold.dim_products p 
	on f.product_key = p.product_key
	where order_date is not null
	group by year(f.order_date),p.product_name
)
select 
	order_year,
	product_name,
	current_sales,
	avg(current_sales) over(partition by product_name)                 as avgerage_sales,
	current_sales - avg(current_sales) over(partition by product_name) as differnce_avg,
	case 
		when current_sales - avg(current_sales) over(partition by product_name) > 0 then 'above avg'
		when current_sales - avg(current_sales) over(partition by product_name) < 0 then 'below avg'
		else 'avg'
	end                                                                as avg_change,
  -- Year-over-Year Analysis
	lag(current_sales) over(partition by product_name order by order_year asc) as previous_year_sales,
	current_sales - lag(current_sales) over(partition by product_name order by order_year asc) as differnece_py_sales,
	case 
		when current_sales - lag(current_sales) over(partition by product_name order by order_year asc) > 0 then 'increase'
		when current_sales - lag(current_sales) over(partition by product_name order by order_year asc) < 0 then 'decrease'
		else 'no change'
	end                                                                as previous_year_change
from yearly_product_sales
order by product_name,order_year;
