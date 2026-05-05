use AmazoneSales;
select * from orders;

-- Q1. Total number of orders 

select count(distinct order_id) as total_orders from orders;


-- Q2. Total sales value 

select round(sum(total_sales),2) as total_sales from orders;

-- Q3. Top 5 products by total sales

select product,sum(total_sales) as product_sales  from orders group by product order by product_sales desc limit 5;


-- Q4. Monthly total sales (highest to lowest)

select month,sum(total_sales) as monthly_sales from orders group by month order by monthly_sales desc;

-- Q5. Category with highest average order value

select category , round(avg(total_sales),2) as avg_sales from orders group by category order by avg_sales limit 1;

 -- Q6. Orders count by day of month
 
 select day,count(order_id) as total_orders from orders group by day order by day;
 
 
 -- Q7. Top 3 products by % contribution to total sales
 
 select product , round(sum(total_sales),2) as product_sales , round(sum(total_sales)*100/(select sum(total_sales) from orders),2) as product_percentage from orders group by product order by product_percentage desc limit 3;

-- Q8. Month-over-Month sales growth

with monthly_sales as (
 select month , sum(total_sales) as total_sales from orders group by month 
 )
 select month, total_sales ,
 round((total_sales - lag(total_sales) over (order by month)) * 100.0 / lag(total_sales) over(order by month),
 2) as mom_gwroth_per 
 from monthly_sales;



-- Q9. Category with declining sales trend

select category,month , sum(total_sales) as total_sales from orders group by category,month order by category , month ;


--  Q10. High orders but low sales product

select product , count(order_id) as count_total_order , sum(total_sales) as total_sales from orders group by product order by count_total_order desc , total_sales asc limit 5;

-- Q11. Sales performance label

select product , sum(total_sales) as product_sales,avg(total_sales) as product_avg,
case
	when sum(total_sales) >(select avg(total_sales) from orders)
	then 'high performence'
	else 'low performance' 
end as prod_performance
from orders group by product;



select * from orders;


-- Q12 total sales by pyment method 

select payment_method, sum(total_sales) as total_sales from orders group by payment_method order by total_sales desc;

 
-- Q13 Which are the top 5 customers by total spending?

select customer_name , sum(total_sales) as total_spent from orders group by customer_name order by total_spent desc limit 5;


-- Q14 Which products were sold more than the average quantity?

select product , sum(quantity) as total_qty from orders group by product having total_qty > (select avg(quantity) from orders);
 
-- Q15 What is the percentage of Completed, Pending, and Cancelled orders?

select status , round( count(*) * 100 /(select count(*) from orders),2) as percenatge from orders group by status;


-- Q16. Which customer location generates the highest revenue?

select customer_location, sum(total_sales) as total_sales from orders group by customer_location order by total_sales desc;

-- Q17. Which products have the highest number of cancelled orders?

select product, count(*) as cancelled_order from orders where status="cancelled" group by product order by cancelled_order desc;

-- Interview tip (say this!)

-- “I grouped data at different granularities (product, category, month)
-- to understand revenue concentration, growth trends, and performance gaps.” 
-- “I analyzed the orders data using aggregations, subqueries, and window functions to understand revenue trends, customer behavior, and product performance.” 