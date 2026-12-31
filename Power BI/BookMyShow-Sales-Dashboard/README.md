# BookMyShow Sales Dashboard (MySQL + Power BI)

An interactive sales dashboard built on a BookMyShow booking database (112,689 booking records).

![Dashboard](Dashboard.png)

**Project type:** Data Analytics / Business Intelligence (SQL + Power BI)

## SQL database connection
Power BI is connected to a local MySQL database using MySQL Connector/NET.

`MySQL database (bookmyshow)` → `SQL view (vw_sales)` → `Power BI` → `Dashboard`

| Setting | Value |
|---|---|
| Server | `localhost` |
| Database | `bookmyshow` |
| Loaded into Power BI | `vw_sales` |

## Business questions
- How much revenue and how many tickets did confirmed bookings bring in?
- Which categories, titles and cities earn the most?
- How does revenue change month by month?
- Which payment modes do customers use?

## Files
| File | What it is |
|---|---|
| `BookMyShow_Dashboard_Views.sql` | View that feeds the dashboard |
| `BookMyShow_Dashboard.pbix` | Power BI report |
| `Dashboard.png` | Dashboard preview |

## Tools
- **MySQL**: data storage, joins and views
- **Power BI Desktop**: DAX measures and visuals

## How it works
1. The database comes from my BookMyShow SQL project, which creates the tables and loads the data.
2. `BookMyShow_Dashboard_Views.sql` joins bookings, shows, events, venues and customers into one view, `vw_sales`.
3. `BookMyShow_Dashboard.pbix` connects to `vw_sales` and builds the report.

## Key metrics (status = Booked)
| Metric | Value |
|---|---|
| Revenue | 167.03M |
| Tickets sold | 283K |
| Bookings | 103K |
| Average booking value | 1.62K |

## Dashboard features
- Monthly revenue trend
- Revenue by category and city
- Top 10 titles by revenue
- Bookings by payment mode
- Filters for booking date, category and city

## Insights
- Events is the highest-earning category (about 61M), followed by Movies (about 48M).
- Delhi-NCR leads all cities in revenue; Lucknow is the lowest.
- Monthly revenue peaks in early 2024 and is mostly lower afterwards.

## How to run
1. Set up the database with `BookMyShow_Project.sql` from the SQL project, then run `BookMyShow_Dashboard_Views.sql`.
2. Open the `.pbix` file and enter your own MySQL credentials.

[Back to portfolio](../../README.md)
