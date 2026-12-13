-- =====================================================
-- SQL Data Cleaning Project | MySQL
-- Raw table : ORDER_DETAILS  (10,000 rows, all VARCHAR)
-- Clean table: SALES_DATA1 (9,500 rows)
-- =====================================================


CREATE DATABASE PROJECT;
USE PROJECT;

-- 1. REMOVE DUPLICATES.
-- 2. STANDARDISE THE DATA.
-- 3. NULL VALUES (OR) BLANK VALUES.
-- 4. CHNAGE DATA TYPE AND ADD NEW COLUMNS
-- 5. REMOVE ANY COLUMNS.

CREATE TABLE ORDER_DETAILS (
    order_id INT,
    customer_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15),
    age VARCHAR(10),
    city VARCHAR(50),
    product_category VARCHAR(50),
    quantity INT,
    unit_price VARCHAR(20),
    order_date VARCHAR(20),
    payment_method VARCHAR(30),
    order_status VARCHAR(30),
    coupon_code VARCHAR(20),
    alt_phone VARCHAR(15)
);

-- =====================
-- 1. REMOVE DUPLICATES
-- =====================


-- 1.1 PROFILING (BEFORE CLEANING)

SELECT * FROM ORDER_DETAILS;

SELECT COUNT(*) FROM ORDER_DETAILS;

SELECT COUNT(*) AS TOTAL_ROWS, COUNT(DISTINCT order_id) AS UNIQUE_ORDER 
FROM ORDER_DETAILS;

-- 1.2 CREATE NEW TABLE WITH EXICTING TABLE

CREATE TABLE SALES_DATA
SELECT * FROM ORDER_DETAILS;

SELECT * FROM SALES_DATA;
SELECT COUNT(*) FROM SALES_DATA;

SELECT *,
ROW_NUMBER() 
OVER(PARTITION BY order_id,customer_name,email,phone,age,city,product_category,quantity,unit_price,order_date,payment_method,order_status,coupon_code,alt_phone)
row_N
FROM SALES_DATA;

-- 1.3 FIND DUPLICATES

WITH duplicate_row AS
(SELECT *,
ROW_NUMBER() 
OVER(PARTITION BY order_id,customer_name,email,phone,age,city,product_category,quantity,unit_price,order_date,payment_method,order_status,coupon_code,alt_phone)
row_N
FROM SALES_DATA)
SELECT * FROM duplicate_row
WHERE row_N > 1;

SELECT * FROM SALES_DATA
WHERE order_id = 103952;

WITH duplicate_row AS
(SELECT *,
ROW_NUMBER() 
OVER(PARTITION BY order_id,customer_name,email,phone,age,city,product_category,quantity,unit_price,order_date,payment_method,order_status,coupon_code,alt_phone)
row_N
FROM SALES_DATA)
DELETE FROM duplicate_row
WHERE row_N > 1;

-- 1.4 CREATE A NEW TABLE TO REMOVE DUPLICATE ROWS

CREATE TABLE `sales_data1` (
  `order_id` int DEFAULT NULL,
  `customer_name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `age` varchar(10) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `product_category` varchar(50) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `unit_price` varchar(20) DEFAULT NULL,
  `order_date` varchar(20) DEFAULT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  `order_status` varchar(30) DEFAULT NULL,
  `coupon_code` varchar(20) DEFAULT NULL,
  `alt_phone` varchar(15) DEFAULT NULL,
  `row_num` INT 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


SELECT * FROM SALES_DATA1;

INSERT INTO sales_data1
SELECT *,
ROW_NUMBER() 
OVER(PARTITION BY order_id,customer_name,email,phone,age,city,product_category,quantity,unit_price,order_date,payment_method,order_status,coupon_code,alt_phone)
row_num
FROM SALES_DATA;

SELECT COUNT(*) FROM SALES_DATA1;

SELECT * FROM SALES_DATA1
WHERE row_num > 1;

-- 1.5 DELETE DUPLICATE RECORDS

DELETE FROM SALES_DATA1
WHERE row_num = 2;

DELETE FROM SALES_DATA1
WHERE row_num = 3;

SELECT * FROM SALES_DATA1;

-- 1.6 AFTER REMOVE DUPLICATES

SELECT * FROM SALES_DATA1
WHERE row_num > 1;

SELECT COUNT(*) FROM SALES_DATA1;



-- ======================
-- 2. STANDARIZING DATA
-- ======================


SELECT * FROM SALES_DATA1;

SELECT customer_name,LENGTH(customer_name),TRIM(customer_name),LENGTH(TRIM(customer_name))
FROM SALES_DATA1;

UPDATE SALES_DATA1 SET customer_name = TRIM(customer_name);

-- 2.1 CHANGE PAYMENT_METHOD (CC INTO 'Credit Card') AND (COD INTO 'Cash on Delivery')

SELECT payment_method,COUNT(payment_method) FROM SALES_DATA1
GROUP BY payment_method;

SELECT payment_method FROM SALES_DATA1
WHERE payment_method LIKE 'CC';

UPDATE SALES_DATA1 SET payment_method = 'Credit Card'
WHERE payment_method = 'CC';

UPDATE SALES_DATA1 SET payment_method = 'Cash on Delivery'
WHERE payment_method = 'COD';

SELECT * FROM SALES_DATA1;

-- 2.2 CHANGE CITY INTO fIRST LETTER CAPITAL

SELECT city,LOWER(TRIM(city)),TRIM(CONCAT(UPPER(SUBSTRING(city,1,1)),LOWER(SUBSTRING(city,2)))) FROM SALES_DATA1;

UPDATE SALES_DATA1 SET city = TRIM(CONCAT(UPPER(SUBSTRING(city,1,1)),LOWER(SUBSTRING(city,2))));

SELECT city,COUNT(city) FROM SALES_DATA1
GROUP BY city ORDER BY city ASC;

SELECT * FROM SALES_DATA1;

-- 2.3 CHANGE BANGALORE INTO BENGALURU

SELECT * FROM SALES_DATA1;

SELECT * FROM SALES_DATA1 WHERE city LIKE 'B%';

UPDATE SALES_DATA1 SET city = 'Bengaluru'
WHERE city LIKE 'B%';

-- 2.4 CHANGE DATE FORMAT

SELECT * FROM SALES_DATA1;

SELECT order_date old_date,
CASE 
	WHEN order_date LIKE '____-__-__' THEN STR_TO_DATE(order_date,'%Y-%m-%d')
    WHEN order_date LIKE '__-___-____' THEN STR_TO_DATE(order_date,'%d-%M-%Y')
    WHEN order_date LIKE '__/__/____' THEN STR_TO_DATE(order_date,'%d/%m/%Y')
END AS new_date
FROM SALES_DATA1;

UPDATE SALES_DATA1 SET order_date = CASE 
	WHEN order_date LIKE '____-__-__' THEN DATE_FORMAT(STR_TO_DATE(order_date,'%Y-%m-%d'),'%Y-%m-%d')
    WHEN order_date LIKE '__-___-____' THEN DATE_FORMAT(STR_TO_DATE(order_date,'%d-%M-%Y'),'%Y-%m-%d')
    WHEN order_date LIKE '__/__/____' THEN DATE_FORMAT(STR_TO_DATE(order_date,'%d/%m/%Y'),'%Y-%m-%d')
END;

-- 2.5 CHANGE NAME INTO LOWER CASE

SELECT customer_name,LOWER(customer_name) FROM SALES_DATA1;

UPDATE SALES_DATA1 SET customer_name = LOWER(customer_name);

SELECT * FROM SALES_DATA1;

-- 2.6 CAPITALIZE NAME ONLY STARTING LETTER 
-- 2.6.1 CHANGE FIRST LETTER INTO CAPTITAL

SELECT * FROM SALES_DATA1;

SELECT customer_name,UPPER(SUBSTRING(customer_name,1,1)),
LOWER(SUBSTRING(customer_name,2)),
CONCAT(UPPER(SUBSTRING(customer_name,1,1)),LOWER(SUBSTRING(customer_name,2)))
FROM SALES_DATA1;

UPDATE SALES_DATA1 SET customer_name = CONCAT(UPPER(SUBSTRING(customer_name,1,1)),LOWER(SUBSTRING(customer_name,2)));

-- 2.6.2 CHANGE LAST LETTER INTO CAPTITAL

SELECT customer_name,
SUBSTRING_INDEX(customer_name,' ',1) AS first_N,
CONCAT(
UPPER(LEFT(SUBSTRING_INDEX(customer_name,' ',-1),1)),
LOWER(SUBSTRING(SUBSTRING_INDEX(customer_name,' ',-1),2))
) AS last_N,
CONCAT(
SUBSTRING_INDEX(customer_name,' ',1),' ',
UPPER(LEFT(SUBSTRING_INDEX(customer_name,' ',-1),1)),
LOWER(SUBSTRING(SUBSTRING_INDEX(customer_name,' ',-1),2))
) AS customer_name

FROM SALES_DATA1;

UPDATE sales_data1
SET customer_name = 
CONCAT(
    UPPER(LEFT(SUBSTRING_INDEX(customer_name,' ',1),1)),
    LOWER(SUBSTRING(SUBSTRING_INDEX(customer_name,' ',1),2)),
    ' ',
    UPPER(LEFT(SUBSTRING_INDEX(customer_name,' ',-1),1)),
    LOWER(SUBSTRING(SUBSTRING_INDEX(customer_name,' ',-1),2))
);

SELECT * FROM SALES_DATA1;
SELECT COUNT(*) FROM SALES_DATA1;

-- 2.7 REMOVE UNWANTED SPACE AND +91- IN PHONE

SELECT phone,LENGTH(phone),REPLACE(phone,' ',''),LENGTH(REPLACE(phone,' ','')) FROM SALES_DATA1;

SELECT phone,LENGTH(phone),RIGHT(TRIM(REPLACE(phone,' ','')),10),LENGTH(RIGHT(TRIM(REPLACE(phone,' ','')),10)) FROM SALES_DATA1;

SELECT phone,RIGHT(REPLACE(TRIM(phone),' ',''),10) FROM SALES_DATA1;

UPDATE SALES_DATA1 SET phone = RIGHT(TRIM(REPLACE(phone,' ','')),10)
WHERE phone IS NOT NULL;

SELECT * FROM SALES_DATA1;

-- 2.8 REMOVE .0 INTO AGE

SELECT age, REPLACE(age,'.0','') FROM SALES_DATA1;

UPDATE SALES_DATA1 SET age = REPLACE(age,'.0','');

SELECT * FROM SALES_DATA1;



-- ======================
-- 3 NULL OR BLANK ROWS
-- ======================


-- 3.1 INVALID VALUES AGE(0,-5,150,999), QUANTITY = 0, UNIT_PRICE = -999 CHANGE INTO 'NULL'

SELECT * FROM SALES_DATA1;

 #AGE

SELECT age,COUNT(age) FROM SALES_DATA1
WHERE age BETWEEN 18 AND 100
GROUP BY age
ORDER BY age ASC; -- 510 CHANGE (' ' = 475 BLANK ROW)(-5 = 9ROWS),(0 = 7ROWS),(150 = 9ROWS),(999 =10ROWS)

UPDATE SALES_DATA1 SET age = NULL
WHERE age NOT BETWEEN 18 AND 100;

SELECT COUNT(age) FROM SALES_DATA1
WHERE age = NULL;
SELECT MIN(age), MAX(age) FROM SALES_DATA1;

#QUANTITY

SELECT quantity, COUNT(quantity) FROM SALES_DATA1
GROUP BY quantity
ORDER BY quantity; -- 25 QUANTITY IS (0 QUALITY)

UPDATE SALES_DATA1 SET quantity = NULL
WHERE quantity = 0;

#UNIT_PRICE

SELECT unit_price, COUNT(unit_price) FROM SALES_DATA1
GROUP BY unit_price
ORDER BY unit_price;

UPDATE SALES_DATA1 SET unit_price = NULL
WHERE unit_price = -999.0; -- 136 UNIT PRICE IS -999.0

UPDATE SALES_DATA1 SET unit_price = NULL
WHERE unit_price = '';

SELECT * FROM SALES_DATA1;

-- 3,2 CHANGE COUPEN CODE NULL INTO 'NO COUPON'

SELECT coupon_code, COUNT(coupon_code) FROM SALES_DATA1
GROUP BY coupon_code
ORDER BY coupon_code; -- 6747 VALUES IS BLANK ROW

UPDATE SALES_DATA1 SET coupon_code = 'No Coupon'
WHERE coupon_code = ''; -- 6747

-- 3.3 FILL NAME,EMAIL,CITY,PAYMENT INTO 'UNKNOWN'

SELECT  customer_name,COUNT(customer_name),
		email,COUNT(email),
		city,COUNT(city),
        payment_method,COUNT(payment_method)
FROM SALES_DATA1
GROUP BY customer_name,email,city,payment_method;

#NAME

SELECT customer_name,COUNT(customer_name) FROM SALES_DATA1 
WHERE customer_name = ' '; #102 BLANK ROW IN CUSTOMER_NAME

UPDATE SALES_DATA1 SET customer_name = 'Unknown'
WHERE customer_name = ' ';

#EMAIL

SELECT email,COUNT(email) FROM SALES_DATA1 
WHERE email = ''; -- 375 BLANK ROWS IN EMAIL

UPDATE SALES_DATA1 SET email = 'Unknown'
WHERE email = '';

#CITY

SELECT city,COUNT(city) FROM SALES_DATA1 
WHERE city = ''; -- 300 BLANK ROWS IN CITY

UPDATE SALES_DATA1 SET city = 'Unknown'
WHERE city = '';

#PAYMENT_METHOD

SELECT payment_method,COUNT(payment_method) FROM SALES_DATA1 
WHERE payment_method = ''; -- 181 BLANK ROWS IN PAYMENT_METHOD

UPDATE SALES_DATA1 SET payment_method = 'Unknown'
WHERE payment_method = '';

SELECT alt_phone,COUNT(alt_phone) FROM SALES_DATA1 
WHERE alt_phone = '';

UPDATE SALES_DATA1 SET alt_phone = NULL
WHERE alt_phone = '';

SELECT * FROM SALES_DATA1;



-- ======================
-- 4.CHANGE DATA TYPE
-- ======================

-- 4.1 CHANGE DATE TYPE (order_id, age, quantity) - 'INT', unit_price = 'DECIMAL', order_date = 'DATE'

ALTER TABLE SALES_DATA1 MODIFY COLUMN order_id INT;

ALTER TABLE SALES_DATA1 MODIFY COLUMN age INT;

ALTER TABLE SALES_DATA1 MODIFY COLUMN quantity INT;

ALTER TABLE SALES_DATA1 MODIFY COLUMN unit_price DECIMAL(10,2);

ALTER TABLE SALES_DATA1 MODIFY COLUMN order_date DATE;

-- 4.2 ADD NEW COLUMN

ALTER TABLE SALES_DATA1 ADD COLUMN has_alt_phone VARCHAR(3), ADD COLUMN total_amount DECIMAL(15,2), ADD COLUMN order_month VARCHAR(10);

UPDATE SALES_DATA1 SET has_alt_phone = 'No'
WHERE alt_phone = NULL; -- 6240 BLANK ROW CHANGE TO 'NO'  

UPDATE SALES_DATA1 SET has_alt_phone = 'Yes'
WHERE alt_phone IS NOT NULL; -- 3260 CHANGE TO 'YES'

UPDATE SALES_DATA1 SET total_amount = quantity*unit_price;

UPDATE SALES_DATA1 SET order_month = DATE_FORMAT(order_date, '%Y-%m');


SELECT * FROM SALES_DATA1;

-- 4.3 CHECK BLANK ROWS

SELECt
	SUM(order_id = '') order_id, SUM(order_id = ' ') order_id,
	SUM(customer_name = '') customer_name, SUM(customer_name = ' ') customer_name,
    SUM(email = '') email, SUM(email = ' ') email,
    SUM(phone = '') phone, SUM(phone = ' ') phone,
    SUM(payment_method = '') payment_method, SUM(payment_method = ' ') payment_method,
    SUM(age = '') age, SUM(age = ' ') age,
    SUM(city = '') city, SUM(city = ' ') city,
    SUM(product_category = '') product_category, SUM(product_category = ' ') product_category,
    SUM(quantity = ' ') quantity, SUM(quantity = ' ') quantity,
    SUM(unit_price = '') unit_price, SUM(unit_price = ' ') unit_price,
    SUM(order_status = '') order_status, SUM(order_status = ' ') order_status,
    SUM(coupon_code = '') coupon_code, SUM(coupon_code = ' ') coupon_code,
    SUM(alt_phone = '') alt_phone, SUM(alt_phone = ' ') alt_phone
FROM SALES_DATA1;



-- ======================
-- 6. REMOVE ANY COLUMN
-- ======================


-- DROP COLUMN row_num

ALTER TABLE SALES_DATA1 DROP COLUMN row_num;

-- 6. DUPLICATE FINAL CHECK

SELECT order_id, COUNT(*) FROM SALES_DATA1 GROUP BY order_id HAVING COUNT(*) > 1; #0 DUPLICATE

-- 6.1 FINAL VALIDATION

SELECT COUNT(*) AS total_rows,
	   COUNT(DISTINCT order_id) AS unique_orders,
       MIN(AGE) , MAX(AGE),
       MIN(unit_price), MAX(unit_price),
       MIN(order_date), MAX(order_date)
FROM SALES_DATA1;


-- =========================
-- BEFORE VS AFTER CHECK 
-- =========================


-- 1. RAW DATA

SELECT * FROM ORDER_DETAILs LIMIT 20;

-- 2. ROW COUNT BEFORE VS AFTER

SELECT 'order_details', COUNT(*) AS total_rows FROM order_details
UNION ALL
SELECT 'sales_data1', COUNT(*) FROM sales_data1;

-- 3. CITY BEFORE

SELECT DISTINCT city FROM order_details ORDER BY city;

-- 4. CITY AFTER

SELECT DISTINCT city FROM sales_data1 ORDER BY city;

-- 5. PAYMENT METHOD BEFORE AND AFTER 

SELECT DISTINCT(payment_method) FROM order_details;
SELECT DISTINCT(payment_method) FROM sales_data1;

-- 6. CLEAN DATA SAMPLE

SELECT * FROM sales_data1 LIMIT 20;

-- 7. DATA TYPES

DESCRIBE order_details;
DESCRIBE sales_data1;
