/*Select * 
from Dataset_clean */

-- sql query for top 10 profitable products 

SELECT top 10 
	product_name, 
	ROUND(SUM(PROFIT), 2) AS profit_per_product
FROM Dataset_clean
GROUP BY product_name
order by profit_per_product DESC;


--sql query for top 10 customers by sales 

SELECT top 10 
	customer_name, 
	SUM(sales) AS Sales_per_customer 
FROM Dataset_clean
GROUP BY customer_name
ORDER BY Sales_per_customer DESC;


-- Region-wise total sales 

SELECT 
	region, 
	SUM(sales) AS Sales_per_region
FROM Dataset_clean
GROUP BY region
ORDER BY Sales_per_region DESC;


-- Category wise average profit 

SELECT 
	category, 
	ROUND(AVG(profit), 2) AS Average_Profit
FROM Dataset_clean
GROUP BY category
ORDER BY Average_Profit DESC;


-- Highest Discount Category

SELECT top 1
	category, 
	ROUND(MAX(discount), 3) AS DISCOUNT
FROM Dataset_clean
GROUP BY category 
ORDER BY DISCOUNT DESC;

-- orders with negative profits 
SELECT 
	order_id, 
	ROUND(profit, 3) AS Negative_profit
from Dataset_clean
where profit < 0
order by Negative_profit ASC;

--MONTHLY SALES TREND 
SELECT 
	YEAR(order_date) AS Sales_Year,
	MONTH(order_date) AS Sales_month, 
	DATENAME(MONTH, order_date) AS Month_name,
	SUM(SALES) AS Total_Sales
FROM Dataset_clean
GROUP BY 
	YEAR(order_date),
	MONTH(order_date),
	DATENAME(MONTH, order_date)
ORDER BY
	Sales_Year, 
	Sales_month;


-- Market wise revenue analysis 

SELECT 
	market, 
	SUM(sales) AS Revenue
FROM Dataset_clean
GROUP BY market
ORDER BY Revenue DESC;

--Top performing sub categories 
Select TOP 10
	sub_category, 
	SUM(sales) AS Total_sales,
	ROUND(SUM(profit), 2) AS Total_profit 
from Dataset_clean
GROUP BY sub_category
ORDER BY 
	Total_profit DESC,
	Total_sales;

-- ship mode usuage analysis 
SELECT 
	ship_mode,
	COUNT(Distinct order_id) AS Total_orders
FROM Dataset_clean
GROUP BY ship_mode
ORDER BY Total_orders DESC;

-- Category wise profitability analysis 

SELECT 
	category, 
	ROUND(SUM(profit), 2) AS Total_Profit
FROM Dataset_clean
GROUP BY category
ORDER BY Total_Profit DESC;
