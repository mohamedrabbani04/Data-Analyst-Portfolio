-- =====================================================
-- ANALYSIS QUERIES on cleaned table: SALES_DATA1
-- =====================================================



USE PROJECT;
SELECT * FROM SALES_DATA1;

-- 1. CITY-WISE TOTAL SALES

SELECT city,
       COUNT(*) AS orders,
       ROUND(SUM(total_amount),2) AS total_sales
FROM sales_data1
WHERE order_status = 'Delivered'
GROUP BY city
ORDER BY total_sales DESC;


-- 2. MONTHLY SALES TREND

SELECT order_month,
       COUNT(*) AS orders,
       ROUND(SUM(total_amount),2) AS total_sales
FROM sales_data1
WHERE order_status = 'Delivered'
GROUP BY order_month
ORDER BY order_month;


-- 3. TOP PAYMENT METHOD

SELECT payment_method,
       COUNT(*) AS orders,
	   ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct
FROM sales_data1
GROUP BY payment_method
ORDER BY orders DESC;


-- 4. ORDER STATUS % (DELIVERED VS CANCELLED vs OTHERS)

SELECT order_status,
       COUNT(*) AS orders,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct
FROM sales_data1
GROUP BY order_status
ORDER BY orders DESC;


-- 5. TOP 5 PRODUCT CATEGORIES BY SALES

SELECT product_category, ROUND(SUM(total_amount),2) AS total_sales
FROM sales_data1
WHERE order_status = 'Delivered'
GROUP BY product_category
ORDER BY total_sales DESC
LIMIT 5;


-- 6. COUPEN vs NO COUPEN: AVERAGE ORDER VALUE

SELECT 
CASE 
	WHEN coupon_code = 'No Coupon' 
    THEN 'No Coupon' 
    ELSE 'Coupon Used' 
    END AS coupon_group,
       COUNT(*) AS orders,
       ROUND(AVG(total_amount),2) AS avg_order_value
FROM sales_data1
GROUP BY coupon_group;

