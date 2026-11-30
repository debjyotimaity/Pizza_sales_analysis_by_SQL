create database pizzas;
use pizzas;

select * from orders;
select * from pizza_types;
select * from pizzas;

-- Q1. Retrieve the total number of orders placed.
select count(order_id) as Total
from orders;

-- Q2. Calculate the total revenue generated from pizza sales.
SELECT 
    ROUND(SUM(o1.quantity * p.price), 2) AS total_revenue
FROM
    order_details o1
        INNER JOIN
    pizzas p ON o1.pizza_id = p.pizza_id;

-- Q3. Identify the highest-priced pizza.
SELECT 
    p1.pizza_type_id, p1.name, p2.price
FROM
    pizza_types p1
        INNER JOIN
    pizzas p2 ON p1.pizza_type_id = p2.pizza_type_id
ORDER BY p2.price DESC
LIMIT 1;

-- Q4. Identify the most common pizza size ordered.
SELECT 
    p.size, COUNT(o.order_details_id) AS total
FROM
    order_details o
        INNER JOIN
    pizzas p ON o.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY total DESC;

-- Q5. List the top 5 most ordered pizza types along with their quantities.

SELECT 
    p2.name, SUM(o.quantity) AS total
FROM
    order_details o
        INNER JOIN
    pizzas p1 ON o.pizza_id = p1.pizza_id
        INNER JOIN
    pizza_types p2 ON p1.pizza_type_id = p2.pizza_type_id
GROUP BY p2.name
ORDER BY total DESC
LIMIT 5;

-- Q6. Join the necessary tables to find the total quantity of each pizza category ordered.
SELECT 
    p2.category, SUM(o.quantity) AS total
FROM
    order_details o
        INNER JOIN
    pizzas p1 ON o.pizza_id = p1.pizza_id
        INNER JOIN
    pizza_types p2 ON p1.pizza_type_id = p2.pizza_type_id
GROUP BY p2.category
ORDER BY total DESC;

-- Q7. Determine the distribution of orders by hour of the day.
select hour(time) as as_Hour , count(order_id) as total
from orders
group by as_hour;

-- Q8. Join relevant tables to find the category-wise distribution of pizzas.
select category, count(name) as name
from pizza_types
group by category;

-- Q9. Group the orders by date and calculate the average number of pizzas ordered per day.
SELECT 
    ROUND(AVG(quantity), 0)
FROM
    (SELECT 
        orders.date, SUM(order_details.quantity) AS quantity
    FROM
        orders
    INNER JOIN order_details ON orders.order_id = order_details.order_id
    GROUP BY orders.date) AS order_quantity;

-- Q10. Determine top 3 most ordered pizza based on the revenue 
select p.name , sum(o.quantity*o1.price) as total_revenue
from order_details o inner join pizzas o1 on o.pizza_id=o1.pizza_id
inner join pizza_types p on o1.pizza_type_id = p.pizza_type_id
group by name
order by total_revenue desc limit 3;

-- Q11. Calculate the percentage contribution of each pizza type to total revenue.
select p1.category, round((sum(o.quantity*p2.price) / ( select
    ROUND(SUM(o1.quantity * p.price), 2)  as total_revenue
FROM
    order_details o1
        INNER JOIN
    pizzas p ON o1.pizza_id = p.pizza_id) )*100,2) as revenue
from pizza_types p1 inner join pizzas p2 on p1.pizza_type_id=p2.pizza_type_id
inner join order_details o on p2.pizza_id = o.pizza_id
group by p1.category
order by revenue desc;

-- Q12. Analyze the cumulative revenue generated over time.

select date, sum(revenue) over(order by date) as cum_revenue
from
(select o2.date, sum(o1.quantity*p.price) as revenue
from order_details o1 inner join pizzas p on o1.pizza_id=p.pizza_id
inner join orders o2 on o1.order_id=o2.order_id
group by o2.date) as sales;

-- Q13. Determine the top 3 most ordered pizza types based on revenue for each pizza category.
select category, name, total_revenue from
(select category, name , total_revenue ,
rank() over(partition by category order by total_revenue desc) as rn from 
(select p1.category, p1.name , sum(o.quantity*p2.price) as total_revenue
from pizza_types p1 inner join pizzas p2 on p1.pizza_type_id=p2.pizza_type_id
inner join order_details o on p2.pizza_id  = o.pizza_id
group by p1.category, p1.name ) as a) as b
where rn<=3;


