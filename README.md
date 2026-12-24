
An analysis of 15,000 food delivery orders and 500 restaurants across 5 Indian cities (Mumbai, Bangalore, Delhi, Kolkata, Chennai), built to answer practical business questions: where demand is highest, which cuisines sell, how customers pay, and where delivery is slow.

**Tools used:** Excel (Power Query, PivotTables, charts), MySQL, Power BI, Tableau

## Dataset

- `zomato_orders.csv` — 15,000 orders: order date/time, delivery time, order value, item count, payment method, customer rating
- `zomato_restaurants.csv` — 500 restaurants: city, area, cuisine, average rating, price range
- The two tables are joined on `restaurant_id`.
- This is an **educational dataset** in a Zomato-style format, not Zomato's internal company data. Only the raw data was taken; all analysis was built independently.

## Key numbers

| Metric | Value |
|---|---|
| Total orders | 15,000 |
| Total order value | ₹1,55,73,886.64 |
| Average order value (AOV) | ₹1,038.26 |
| Average delivery time | 52.39 minutes* |
| Average customer rating | 3.00 / 5 |

\* The dataset does not state a unit for delivery time; values range from 15–90, so minutes is the only sensible unit. This assumption is stated openly.

## Dashboards

![Power BI dashboard](images/powerbi_dashboard.png)

![Tableau dashboard](images/tableau_dashboard.png)

## Findings

**City:** Mumbai has the most orders (3,384) and the highest total order value (₹35,05,818.25). Delhi has the highest average rating (3.02) and the fastest average delivery (51.8 min). Chennai is the slowest (52.8 min) with the highest AOV (₹1,041.13). Overall, city differences in AOV, delivery time and rating are small — no city is dramatically better or worse.

**Cuisine:** Thai (3,267 orders) and Italian (3,104) have the highest demand; Thai also has the highest AOV (₹1,050.06). Chinese has the fewest orders (2,550), yet its AOV (₹1,033.26) is close to the overall average — so the Chinese problem is demand, not per-order spend. Ratings are nearly identical across cuisines (~3.00).

**Payment:** Credit Card is the most used payment method (3,050 orders) with the highest total order value (₹31,61,177.76). Net Banking has the highest AOV (₹1,042.50). The gaps between methods are small — no single payment method dominates.

**Monthly trend:** Orders are broadly flat across the year, with April the busiest month (1,319 orders) — there is no strong seasonality. Thai is the top cuisine in 8 of the 12 months; Chinese is top in none.

**Top restaurants:** Restaurant names are anonymised. Restaurant_116 has the highest total order value (₹50,931.26 from 46 orders). Restaurant_127 has the most orders (50) but ranks only fifth by value, so order count alone does not mean highest revenue. No single restaurant dominates the dataset.

## Project files

- Excel workbook: `excel/food_delivery_analysis.xlsx` — KPIs, city / cuisine / payment / monthly / top-restaurant analysis, charts and findings
- SQL queries: `sql/food_delivery_analysis.sql` — the same business questions answered in MySQL with `JOIN` and `GROUP BY`; SQL results match the Excel numbers
- Power BI dashboard: `powerbi/` — screenshot: `images/powerbi_dashboard.png`
- Tableau dashboard: `tableau/` — screenshot: `images/tableau_dashboard.png`

## How it was built

1. Imported both CSVs with Power Query; ID columns kept as Text so IDs are not mangled into scientific notation and joins match correctly.
2. Built KPI formulas and PivotTable analyses (city, cuisine, payment, monthly, top restaurants) in Excel, with charts and a findings sheet.
3. Answered the same business questions in MySQL using `JOIN`, `GROUP BY`, `ORDER BY` and `LIMIT`, and verified the SQL output against Excel.
4. Built one-page dashboards in Power BI and Tableau from the same KPIs.

## Limitations

- `customer_id` is unique on every order, so repeat-customer behaviour cannot be measured from this dataset.
- Delivery time has no stated unit (assumed minutes, see above).
- Differences between cities, cuisines and payment methods are small; findings state this honestly instead of overstating them.
- Restaurant names are anonymised, so top-restaurant results cannot be tied to real businesses.

## Author

Avinash Mandal
