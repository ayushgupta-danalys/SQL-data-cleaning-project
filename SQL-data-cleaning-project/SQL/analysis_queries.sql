-- highest revenue from product category
select category,sum(quantity*price) as revenue
from raw
group by category
order by revenue desc;

-- product wise revenue
select product,sum(quantity*price) as revenue
from raw
group by product
order by revenue desc;

-- city wise revenue
select city,sum(quantity*price) as revenue
from raw
group by city
order by revenue desc;

-- payment_mode wise revenue
select payment_mode,sum(quantity*price) as revenue
from raw
group by payment_mode
order by revenue desc;

-- average order value by category
SELECT 
    category,
    ROUND(SUM(quantity * price) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM raw
WHERE quantity > 0
  AND price IS NOT NULL
GROUP BY category
ORDER BY avg_order_value DESC;

-- average order value by city
select city,
round(sum(quantity*price)/count(distinct order_id),2) as avg_order_value
from raw
where quantity>0
 and price is not null
group by city
order by avg_order_value;