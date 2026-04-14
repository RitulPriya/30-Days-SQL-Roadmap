#----------------------------------------- DAY 1 -------------------------------------------

/* --Group by (single + multiple columns)
-- Count VS Count(distinct)
-- Sum, avg
--Basic filtering (where)
--Aggregation at correct grain level*/

#Find Total number of orders in the table 
Select count(*) from orders;
#Find number of unqiue customers
select count(distinct customer_id) from orders;
#Calculate total revenue per customers
select sum(amount) total_revenue, customer_id from orders group by customer_id;
#Find average order value per customer 
select avg(amount) AOV, customer_id from orders group by customer_id;
#Count number of orders per city
Select count(*), city from orders group by city ;
#Find total revenue per product category
select sum(amount) total_revenue, product from orders group by product;
#Find number of distinct products purchased per customer 
select count(distinct product)distinct_products, customer_id from orders group by customer_id;
#Find top 5 customers contributing highest revenue
select sum(amount) total_revenue, customer_id from orders group by customer_id order by total_revenue desc limit 5;
#Calculate % contribution of each customer to total revenue 
select (sum(amount)/(select sum(amount) from orders))*100 as percent_contri, customer_id from orders group by customer_id;
#Find customers whose average order value is greater than overall average order value.
select avg(amount) as AOV, customer_id from orders group by customer_id having avg(amount)>(select avg(amount)from orders);