-- BQ 1: Executive KPIs
SELECT SUM(amount) revenue, SUM(profit) profit, SUM(quantity) units, COUNT(DISTINCT p.order_id) orders, ROUND(1.0*SUM(amount)/COUNT(DISTINCT p.order_id),2) aov FROM products p JOIN orders o ON p.order_id=o.order_id;

-- BQ 2: Category performance
SELECT category, SUM(amount) revenue, SUM(profit) profit, SUM(quantity) units FROM products p JOIN orders o ON p.order_id=o.order_id GROUP BY category ORDER BY revenue DESC;

-- BQ 3: Top five sub-categories
SELECT subcategory, SUM(amount) revenue FROM products p JOIN orders o ON p.order_id=o.order_id GROUP BY subcategory ORDER BY revenue DESC LIMIT 5;

-- BQ 3: Bottom five sub-categories
SELECT subcategory, SUM(amount) revenue FROM products p JOIN orders o ON p.order_id=o.order_id GROUP BY subcategory ORDER BY revenue ASC LIMIT 5;

-- BQ 4: State performance
SELECT state, SUM(amount) revenue, SUM(profit) profit, COUNT(DISTINCT p.order_id) orders FROM products p JOIN orders o ON p.order_id=o.order_id GROUP BY state ORDER BY revenue DESC;

-- BQ 5: Payment performance
SELECT payment, SUM(amount) revenue, SUM(profit) profit, COUNT(DISTINCT p.order_id) orders FROM products p JOIN orders o ON p.order_id=o.order_id GROUP BY payment ORDER BY revenue DESC;

-- BQ 6: Monthly performance
SELECT substr(order_date,1,7) month, SUM(amount) revenue, SUM(profit) profit FROM products p JOIN orders o ON p.order_id=o.order_id GROUP BY month ORDER BY month;

-- BQ 7: Loss-making segments
SELECT subcategory, SUM(amount) revenue, SUM(profit) profit FROM products p JOIN orders o ON p.order_id=o.order_id GROUP BY subcategory HAVING SUM(profit)<0 ORDER BY profit;

-- BQ 8: Top ten customers
SELECT customer, SUM(amount) revenue, COUNT(DISTINCT p.order_id) orders, SUM(profit) profit FROM products p JOIN orders o ON p.order_id=o.order_id GROUP BY customer ORDER BY revenue DESC LIMIT 10;

-- BQ 9: Category profit margin
SELECT category, ROUND(100.0*SUM(profit)/NULLIF(SUM(amount),0),2) margin FROM products p JOIN orders o ON p.order_id=o.order_id GROUP BY category ORDER BY margin DESC;

-- BQ 10: Category revenue contribution
SELECT category, SUM(amount) revenue, ROUND(100.0*SUM(amount)/NULLIF(SUM(SUM(amount)) OVER (),0),2) share FROM products p JOIN orders o ON p.order_id=o.order_id GROUP BY category ORDER BY revenue DESC;