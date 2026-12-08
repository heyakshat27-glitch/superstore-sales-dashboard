# Superstore Sales Analysis: Excel, SQL and Power BI

## Business Problem
A retail company wants to understand where its sales come from. Which regions, categories and products drive revenue, who are the best customers, how do sales change over time, and when do customers buy? This project cleans the data in Excel, answers these questions in SQL, and presents the results in an interactive Power BI dashboard.

## Dashboard
![Superstore Sales Dashboard](screenshots/dashboard.png)

The dashboard has total sales and order cards, sales by region, year and month, the top 10 products, and filters for region, category and segment. Its totals were checked against the SQL results (for example total sales of 2.26M and West at 0.71M).

## Dataset
- **Source:** Superstore Sales dataset (Kaggle)
- **Size:** 9,800 rows, 18 columns, 4,922 orders, 1,861 products, 793 customers
- **Period:** 3 January 2015 to 30 December 2018
- **Total sales:** 2,261,536.79 (the dataset does not state a currency)
- **Note:** this version has no Profit, Quantity or Discount columns, so the analysis is about **sales**, not profitability.

## Tools
- **Excel:** data checking and cleaning
- **SQLite and DB Browser for SQLite:** analysis
- **Power BI:** dashboard

## Data Cleaning (Excel)
- Checked every column for blanks. 11 missing postal codes were filled in, and postal codes were stored as text so leading zeros were kept.
- Checked for duplicate rows (ignoring Row ID). None found.
- Order Date and Ship Date were stored as text. Converted them to real dates (`yyyy-mm-dd`).
- Checked Sales values: smallest 0.44, largest 22,638.48. The large order is genuine (a single Cisco TelePresence unit), so it was kept.
- Renamed columns to `snake_case` (for example `order_date`) so they work cleanly in SQL.

## SQL Skills Demonstrated
Aggregation (`SUM`, `COUNT`, `COUNT(DISTINCT)`, `GROUP BY`), subqueries for percentage of total, CTEs, window functions (`LAG`) for year-over-year growth, and date functions (`strftime`).

## Business Questions Answered
| # | Question | File |
|---|----------|------|
| 1 | Which region generates the most sales? | sql/01_sales_by_region.sql |
| 2 | Which categories and sub-categories sell the most? | sql/02_category_sales.sql |
| 3 | Which are the top 10 products? | sql/03_top_products.sql |
| 4 | Who are the top 10 customers? | sql/04_top_customers.sql |
| 5 | How do sales change year over year? | sql/05_yearly_sales.sql |
| 6 | Which months sell the most? | sql/06_monthly_seasonality.sql |
| 7 | Which customer segment buys the most? | sql/07_segment_sales.sql |

## Key Findings

1. **Regions:** West is the top region (31.4% of sales), followed by East (29.6%), Central (21.8%) and South (17.2%). West and East together bring in 61.0%, a moderate lead over the 50% an even split would give.
   **Implication:** Sales are not dependent on one region, but South lags the others, so it is the first place to look for growth.

2. **Sub-categories:** Phones is the top sub-category (327,782.45, 14.5% of sales), followed by Chairs (14.3%) and Storage (9.7%). Together the top 3 of 17 sub-categories bring in 38.5%, more than double an even share (about 17.6%). Fasteners is the smallest at 3,001.96 (0.1%).
   **Implication:** A few sub-categories carry a large part of sales, so they should stay well stocked, and low sellers like Fasteners are candidates for a review of whether they earn their shelf space.

3. **Products:** The top 10 of 1,861 products (about 0.5% of the catalog) account for 10.8% of sales, so revenue is spread across a broad portfolio. The Canon imageCLASS 2200 Advanced Copier is the top product at 61,599.82 (2.72%), more than double the second. The top 10 spans all three categories (5 Office Supplies, 4 Technology, 1 Furniture).
   **Implication:** No single product is critical, so losing one item would not hurt the business much. Category-level planning matters more than product-level planning.

4. **Growth:** Annual sales grew from 479,856.21 in 2015 to 722,052.02 in 2018, a rise of 50.5% (about 14.6% a year). Sales dipped 4.3% in 2016, then grew 30.6% in 2017 and 20.3% in 2018, so growth is strong but slowing.
   **Implication:** The business is growing, but the 2018 slowdown suggests it is worth finding what drove the 2017 jump (for example a region or category) and whether it can be repeated.

5. **Seasonality:** Sales peak in the last months of the year. September, November and December are the top three months, and November and December alone account for 29.7% of annual sales, almost double an even share (16.7%). February is the weakest month at 2.6%.
   **Implication:** Sales are strongly seasonal, so stock and marketing should be planned ahead of September to December, and promotions could be tested in slow months like February to even out revenue.

6. **Customers:** Sean Miller is the top customer (1.11% of sales). The top 10 of 793 customers (about 1.3% of customers) account for 6.82% of sales, roughly five times an even share, but no single customer exceeds 1.11%.
   **Implication:** Top customers are worth a loyalty or retention program, but the business does not depend on any one of them, so the customer base is broad and resilient.

7. **Segments:** Consumer is the largest segment at 50.8% of sales. Sales per customer differ by only 3.93% between the best and worst segment, so the difference in total sales comes mainly from how many customers each segment has, not from higher spending per customer.
   **Implication:** Growing the customer base in each segment matters more than raising spend per customer.

## Recommendations
1. **Plan around the Q4 peak.** Stock up and schedule marketing before September to December, when November and December alone bring in 29.7% of sales.
2. **Test promotions in slow months.** February is only 2.6% of sales, so try small promotions then and compare results.
3. **Investigate the South region.** It has the lowest share (17.2%), so look for the cause, such as fewer customers or a weaker product mix.
4. **Keep top sub-categories stocked and review the weakest.** Phones, Chairs and Storage bring in 38.5% of sales. Review sub-categories like Fasteners (0.1%) once profit data is available.
5. **Study what drove 2017 growth.** Growth slowed from 30.6% to 20.3% in 2018, so find what worked and repeat it.
6. **Offer loyalty benefits broadly.** The top 10 customers are only 6.82% of sales, so retention offers should reach the whole customer base.

## Limitations
- The dataset has no profit, quantity or discount data, so conclusions are about sales only, not profitability.
- It is a sample dataset for practice, so real business data would be messier.
- Only four years of data, from one company, so seasonal and growth patterns may not hold elsewhere.
- Recommendations are suggestions to test, not guaranteed fixes.

## Repo Structure
```
superstore-sales-dashboard/
├── README.md
├── data/          # superstore_clean.csv
├── sql/           # one .sql file per business question
├── dashboard/     # superstore_dashboard.pbix
└── screenshots/   # dashboard.png
```

## How to Run
1. Open DB Browser for SQLite and create a new database.
2. Import `data/superstore_clean.csv` as a table named `orders` (tick "Column names in first line").
3. Run the queries in the `sql/` folder.
4. Open `dashboard/superstore_dashboard.pbix` in Power BI Desktop.
