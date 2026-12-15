/*
===============================================================================
Part-to-Whole Analysis
===============================================================================
Purpose:
    - To find the proportion of each part relative to the whole.
    - To see which categories contribute the most to overall sales.

SQL Functions Used:
    - SUM(): Aggregates values per category.
    - Window Functions: SUM() OVER() for the overall total.
===============================================================================
*/
-- Which categories contribute the most to overall sales?

;with category_sales as 
(
	select 
		p.category,
		sum(f.sales_amount) as total_sales 
	from gold.fact_sales f 
	left join gold.dim_products p 
	on f.product_key = p.product_key
	group by category 
)
select 
	category,
	total_sales,
	sum(total_sales) over() as overall_sales,
	concat(cast(total_sales * 100.0 / nullif(sum(total_sales) over(),0) as decimal(10,2)),' %') as percentage_of_total
from category_sales
order by total_sales desc;
