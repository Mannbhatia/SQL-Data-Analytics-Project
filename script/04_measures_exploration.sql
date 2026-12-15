/*
===============================================================================
Measures Exploration (Key Metrics)
===============================================================================
Purpose:
    - To calculate aggregated metrics (e.g., totals, averages) for quick insights.
    - To identify overall trends or spot anomalies.

SQL Functions Used:
    - COUNT(), SUM(), AVG()
===============================================================================
*/


-- Find the total sales 

select sum(sales_amount) as total_sales from gold.fact_sales;

-- Find how many items are sold 

select sum(quantity) as total_items from gold.fact_sales;

-- Find the average selling price

select avg(price) as avg_price from gold.fact_sales;

-- Find the total number of orders 

select count(order_number) as total_orders from gold.fact_sales;

select count(distinct order_number) as total_orders from gold.fact_sales;

-- Find the total number of products 

select count(product_name) as total_product from gold.dim_products;

-- Find the total number of customers 

select count(customer_key) as total_customers from gold.dim_customers;

-- Find the total number of customers that has placed an order

select count(distinct customer_key) as total_customer from gold.fact_sales;

select (select count(customer_key) from gold.dim_customers)
- (select count(distinct customer_key) from gold.fact_sales);


-- Generate a report that shows all key metrics of the business


select 'Total_sales' as measure_name , sum(sales_amount) as measure_value from gold.fact_sales
union all 
select 'Total_quantity' , sum(quantity) from gold.fact_sales
union all 
select 'avg_price', avg(price) from gold.fact_sales
union all 
select 'total_orders' , count(distinct order_number) from gold.fact_sales
union all
select 'total_product' , count(product_name) from gold.dim_products
union all 
select 'total_customers' , count(customer_key) from gold.dim_customers
union all
select 'total_customer with order' , count(distinct customer_key) from gold.fact_sales

