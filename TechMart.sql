--Which products and categories are driving the most revenue
--How sales performance varies across different regions and time periods
--Customer purchasing patterns and preferences
--The effectiveness of different sales channels (online vs in-store)

SELECT * 
from TechMart_dataset2;

-- calculating total revenue for each category

SELECT DIStinct category, 
		SUM(price * quantity) AS total_revenue
From TechMart_dataset2
GROup BY category
ORDER BY total_revenue DESC;

-- calculated number of orders, average order value and sorted results by total revenue in descending order

SELECT category, SUM(price * quantity) AS total_revenue,
		COUNT(DISTINCT order_id) AS number_of_orders,
        AVG(price * quantity) AS average_order_value
from TechMart_dataset2
GROUP BY category
ORDER BY total_revenue DESC;

-- monthly sales trends with months that had highest and lowest sales performance

SELECT
		substr(order_date,1,7) AS month, 
		SUM(price * quantity) AS total_revenue,
		COUNT(DISTINCT order_id) AS number_of_orders
FROM TechMart_dataset2
GROUP BY month
ORDER BY total_revenue DESC; 

-- effectiveness of different sales channels 

SELECT sales_channel, COUNT(*) AS num_orders
FROM TechMart_dataset2
GROUp BY sales_channel;
-- shows which channel has more transactions 

SELECT sales_channel, AVG(quantity * price) AS avg_order_value
FROM TechMart_dataset2
GROUP BY sales_channel;
-- shows which channel attract bigger purchasesTechMart_datase

SELECT
	sales_channel,
    COUNT(*) AS num_orders,
    AVG(quantity * price) AS avg_order_value,
    SUM(quantity * price) AS total_revenue
FROM TechMart_dataset2
GROUP BY sales_channel
ORDER BY total_revenue DESC; 


    
    





        



