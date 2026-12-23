# E-commerce Orders: SQL Data Cleaning Project

**Tool:** MySQL Workbench  
**Skills:** Data cleaning, window functions (`ROW_NUMBER`), `CASE`, `REGEXP`, string and date functions, data type conversion, business analysis queries

## Project Overview
This project cleans a messy e-commerce orders dataset (10,000 rows, 14 columns) using only SQL, then runs business analysis on the cleaned data. The dataset is synthetic and was created for practice, with data quality problems added on purpose: duplicates, mixed formats, invalid values and missing values.

**Goal:** turn raw, unreliable data into a clean, validated table (9,500 rows) that is ready for analysis.

## Dataset
| Column | Description |
|---|---|
| order_id | Unique order identifier |
| customer_name, email, phone, alt_phone | Customer details |
| age, city | Customer demographics |
| product_category, quantity, unit_price | Order details |
| order_date, payment_method, order_status | Order information |
| coupon_code | Coupon used, if any |

## Before vs After

| Metric | Before | After |
|---|---|---|
| Rows | 10,000 | **9,500** |
| Duplicate order_id | 500 (300 exact, 200 near-duplicates) | 0 |
| Date formats | 3 (YYYY-MM-DD, DD/MM/YYYY, DD-Mon-YYYY) | 1 (`DATE` type) |
| City values | 48 variants (casing, spaces, "Bangalore") | 10 cities + Unknown |
| Payment method values | Mixed (CC, COD, upi, UPI, ...) | 5 standard values + Unknown |
| Phone numbers not in 10-digit format | 1,630 | 0 |
| Invalid age (-5, 0, 150, 999) | 35 | 0 (set to NULL) |
| Invalid quantity (0) | 25 | 0 (set to NULL) |
| Invalid unit_price (-999) | 30 | 0 (set to NULL) |

## Cleaning Steps
1. **Remove duplicates:** `ROW_NUMBER() OVER (PARTITION BY order_id)` and keep the first row of each order.
2. **Standardise text:** `TRIM`, `UPPER` / `LOWER` for proper case on names and cities; "Bangalore" changed to "Bengaluru".
3. **Standardise payment methods:** `CASE` expression mapping CC to Credit Card, COD to Cash on Delivery, upi to UPI.
4. **Clean phone numbers:** removed `+91-`, hyphens and spaces to get 10-digit numbers.
5. **Fix age values:** removed the trailing `.0` and converted to `INT`.
6. **Unify dates:** three formats converted to `YYYY-MM-DD` with `STR_TO_DATE` and `REGEXP`, then changed to the `DATE` type.
7. **Handle invalid values:** impossible values in age, quantity and unit_price set to NULL.
8. **Handle missing values:** see the decisions table below.
9. **Convert data types:** `order_id`, `age`, `quantity` to `INT`; `unit_price` to `DECIMAL(10,2)`.
10. **Add derived columns:** `total_amount` (quantity x unit_price), `order_month`, `has_alt_phone`.
11. **Validate:** row count, unique order IDs, value ranges and distinct values checked after cleaning.

## Missing Value Decisions

| Column | Missing | Decision | Reason |
|---|---|---|---|
| coupon_code | 6,747 (71%) | Filled with "No Coupon" | A missing value means no coupon was used, so it carries information |
| alt_phone | 6,240 (66%) | Kept as NULL, flag column `has_alt_phone` added | A fake number would distort phone analysis |
| age | 475 missing + 35 invalid = 510 | Kept as NULL | Guessing an age would mislead the analysis |
| quantity | 25 invalid | Set to NULL | The true value cannot be recovered |
| unit_price | 136 missing + 30 invalid = 166 | Set to NULL | The true value cannot be recovered |
| customer_name | 102 | Kept as NULL | Not derived from email to avoid wrong guesses |
| email, city, payment_method | 375 / 300 / 181 | Filled with "Unknown" | Keeps these rows visible in group-by reports |

Numeric columns were never filled with 0, because NULL means "unknown" while 0 would wrongly mean "the value is zero".

## Screenshots

### Raw data
![Raw data](screenshots/01_raw_data.png)

### Row count before and after
![Row count](screenshots/02_row_count_before_after.png)

### City values: before and after
![City before](screenshots/03_city_before.png)
![City after](screenshots/04_city_after.png)

### Payment method values: before and after
![Payment before](screenshots/05_payment_before.png)
![Payment after](screenshots/06_payment_after.png)

### Clean data sample and data types
![Clean sample](screenshots/07_clean_data_sample.png)
![Data types](screenshots/08_data_types.png)

### Final validation
![Final validation](screenshots/09_final_validation.png)

## Analysis
Revenue figures use delivered orders only.

### Sales by city
![City sales](screenshots/10_city_sales.png)

- Kolkata had the highest delivered-order sales at about 4.86M from 202 orders, followed by Trichy (4.43M) and Delhi (4.42M).
- Chennai had the lowest sales among named cities (3.16M from 160 orders).
- About 1.62M (68 orders) belongs to "Unknown" city, where the city value was missing in the raw data.

### Monthly sales trend
![Monthly trend](screenshots/11_monthly_trend.png)

- Delivered sales peaked in August 2024 (2.33M), with July 2024 close behind (2.20M). The lowest month was February 2024 (1.38M).
- From November 2024 onwards, monthly sales stayed mostly between 1.7M and 2.1M. The last month in the data, November 2025, was lower at 1.58M.
- Total delivered sales across the 23 months: about 42.4M.

### Order status distribution
![Order status](screenshots/12_order_status_pct.png)

- Order statuses are almost evenly split, each close to 20%: Cancelled 20.44%, Delivered 20.29%, Returned 19.99%, Shipped 19.64%, Pending 19.63%.
- Cancelled and returned orders together make up 40.43% of all orders.
- The even split reflects the synthetic nature of this practice dataset.

### Top payment methods
![Payment method](screenshots/13_top_payment_method.png)

- UPI was the most used payment method with 2,219 orders (23.36%), followed by Credit Card (20.40%) and Cash on Delivery (19.91%).
- Debit Card (17.47%) and Net Banking (16.96%) were the least used.
- 1.91% of orders (181) have an Unknown payment method because the value was missing in the raw data.

## Files in This Folder
- `DataCleaning_Project.sql`: complete cleaning script, step by step
- `Analysis_Queries.sql`: business analysis queries
- `messy_orders_10k.csv`: raw dataset (10,000 rows)
- `screenshots/`: query outputs

[Back to portfolio](../../README.md)

## How to Reproduce
1. Create a MySQL table with all columns as `VARCHAR` and load `messy_orders_10k.csv` into it as the raw table.
2. Run `DataCleaning_Project.sql` to build the cleaned table.
3. Run `Analysis_Queries.sql` on the cleaned table.

