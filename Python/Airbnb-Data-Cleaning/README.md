# Airbnb NYC 2019: Data Cleaning

## Overview
Cleaning of the New York City Airbnb Open Data from Kaggle: 48,895 listings and 16 columns.
The goal is to turn the raw file into an analysis-ready dataset and to document the reason behind every cleaning decision.

## Objective
Fix missing values, invalid entries, wrong data types, skewed columns and outliers using Python and Pandas.

## Dataset
Source: [New York City Airbnb Open Data (Kaggle)](https://www.kaggle.com/datasets/dgomonov/new-york-city-airbnb-open-data)

## Cleaning Steps
1. Data quality report (shape, data types, missing values, duplicates)
2. Duplicates check on full rows and on listing `id`
3. Missing values: `reviews_per_month` filled with 0, `name` and `host_name` with "Unknown", `last_review` left missing
4. `last_review` converted to datetime
5. Removed 11 listings with price = 0
6. Skewness check on 5 numeric columns
7. Outlier detection with the IQR method, then treatment per column (clip or keep, based on meaning)
8. Text cleaning: whitespace stripped, title case on category columns
9. Before vs after comparison and cleaned file saved

## Key Decisions
| Column | Action | Reason |
|---|---|---|
| `reviews_per_month` | Nulls filled with 0, clipped at IQR upper bound | No reviews means 0 per month. Max of 58.5 was unrealistic. |
| `price` | Clipped at 334 (IQR upper bound) | Extreme prices (up to 10,000) distort averages. |
| `minimum_nights` | Clipped at 365 | A minimum stay above one year is unrealistic. Monthly rentals are real. |
| `number_of_reviews`, `calculated_host_listings_count` | Kept as is | Extreme values are real (popular listings, large hosts). |

## Key Results
| Metric | Before | After |
|---|---|---|
| Rows | 48,895 | 48,884 |
| Missing values | 20,141 | 10,051 (all genuine `last_review` gaps) |
| Rows with price = 0 | 11 | 0 |
| Max price | 10,000 | 334 |
| Max minimum_nights | 1,250 | 365 |
| Max reviews_per_month | 58.5 | 3.89 |
| `last_review` type | text | datetime |

![Before vs After](screenshots/before_after_table.png)

![Price Before and After](screenshots/price_before_after.png)

## Limitation
Clipping changes the real values of extreme listings, so average `price` after cleaning understates luxury listings. Use the original `price` for high-end analysis.

## Tools
Python, Pandas, NumPy, Matplotlib, Jupyter Notebook

## Project Structure
```
Airbnb-Data-Cleaning/
├── README.md
├── requirements.txt
├── Airbnb_Data_Cleaning.ipynb
├── AB_NYC_2019.csv
├── AB_NYC_2019_cleaned.csv
└── images/
    ├── before_after_table.png
    └── price_before_after.png
```

## How to Run
1. Keep the notebook and `AB_NYC_2019.csv` in the same folder
2. Install requirements: `pip install -r requirements.txt`
3. Run `jupyter notebook`, open `Airbnb_Data_Cleaning.ipynb` and choose Kernel > Restart & Run All

[Back to portfolio](../../README.md)
