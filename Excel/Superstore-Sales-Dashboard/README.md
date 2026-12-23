# Superstore Sales Dashboard (Excel)

## Objective
To analyse the sales and profit of a sample US Superstore from 2014 to 2017
using an interactive Excel dashboard.

## Tools Used
Microsoft Excel 2010: Pivot Tables, Charts, Slicers,
GETPIVOTDATA, VLOOKUP, RANK

## Dataset
[Superstore Dataset (Kaggle)](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)
9,994 rows of order, customer, product, sales and profit data.

## Dashboard Features
- KPIs: Total Sales, Total Profit, Profit %
- Monthly sales and quantity trends
- Sales by year, sub-category, category, segment and ship mode
- Slicers: Year, Month, Segment, Region

## Key Insights
- Total sales: $2.30M, total profit: $286K (12.47% margin)
- 2017 had the highest sales
- November was the strongest month
- West was the top region
- Technology was the top category and Phones the top sub-category
- Tables, Bookcases and Supplies made a loss

## What I Learned
I built this project by following a YouTube tutorial. Some charts did not
respond to slicers because they used pasted values. I fixed this by linking
them to the pivot tables with GETPIVOTDATA.

## Screenshots
### Dashboard
![Dashboard](screenshots/Dashboard.PNG)
### Filtered by 2017
![Dashboard 2017](screenshots/Dashboard_2017.PNG)
### Pivot Tables
![Pivot Table 1](screenshots/Pivot_Table_1.PNG)
![Pivot Table 2](screenshots/Pivot_Table_2.PNG)
### Dataset
![Dataset](screenshots/Dataset.PNG)

## How to Run
1. Download `Superstore_Project.xlsx`.
2. Open it in Microsoft Excel 2010 or later and click **Enable Editing**.
3. Go to the **Dashboard** sheet.
4. Use the Year, Month, Segment and Region slicers to filter the data.

[Back to portfolio](../../README.md)
