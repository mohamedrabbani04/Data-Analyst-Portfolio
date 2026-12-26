# BookMyShow Data Analysis (MySQL)

SQL practice project: 15 business questions on an event-ticketing dataset.
Guided by a YouTube tutorial: [BookMyShow SQL Project Tutorial](https://youtu.be/DwXa85VtnPM). The dataset is a practice dataset, not official BookMyShow data.

## Data
| Table | Rows |
|---|---|
| customers | 25,000 |
| bookings | 112,689 |
| shows | 2,747 |
| events (`eventss`) | 50 |
| venues | 54 |
| ratings | 31,090 |

## Skills used
Joins, GROUP BY, subqueries, window functions (RANK, ROW_NUMBER, NTILE, LAG, running total), primary and foreign keys.

## ER diagram
![ER diagram](screenshots/ER_Diagram.png)

## Business questions
1. Venues in Mumbai and Bengaluru by capacity
2. Number of events per category
3. Average base price per category
4. Venues per city
5. Booked revenue by category
6. Venues hosting the most distinct events
7. Top 10 highest-grossing shows
8. Booked revenue by city
9. Top 5 movies by tickets sold
10. Customers and spend by membership tier
11. Venue revenue rank within each venue type
12. Running total of daily revenue
13. Month-over-month revenue growth
14. Latest booking of each customer
15. Average spend by customer decile

## Key insights
- **Events** earned the most booked revenue (about 60.8 million, 36% of the total), followed by Movies (48.3 million).
- **Plays** earned the least (about 5.5 million).
- **Pushpa 2** (listed as Malayalam) sold the most movie tickets: 21,523.
- **Monthly revenue swings sharply:** from January 2024 to March 2025, April 2024 was the highest (about 18.1 million) and May 2024 the lowest (about 0.9 million, down 95% from April).

## Query results
![Row counts](screenshots/row_counts.png)

### Revenue by category (Q5)
![Q5](screenshots/q05_category_revenue.png)

### Top 5 movies by tickets sold (Q9)
![Q9](screenshots/q09_top_movies.png)

### Customers and spend by membership tier (Q10)
![Q10](screenshots/q10_membership_tier.png)

### Venue ranking by revenue (Q11)
![Q11](screenshots/q11_venue_rank.png)

### Month-over-month revenue growth (Q13)
![Q13](screenshots/q13_month_growth.png)

### Spend deciles (Q15)
![Q15](screenshots/q15_spend_deciles.png)

## How to run
1. Run the CREATE statements in `sql/BookMyShow_Project.sql`.
2. Import the CSVs from `dataset/` in this order: venues, events, customers, shows, bookings, ratings.
3. Run the queries.

[Back to portfolio](../../README.md)
