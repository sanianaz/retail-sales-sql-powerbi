# Power BI dashboard guide

1. Open Power BI Desktop, select Get Data > Text/CSV, and import `data/retail_sales.csv`. Rename the table `retail_sales`.
2. Set sale_date to Date, IDs and quantity to Whole Number, and prices to Decimal Number.
3. Create these measures using Modeling > New measure (one at a time):

```dax
Total Revenue = SUMX(retail_sales, retail_sales[quantity] * retail_sales[unit_price])
Total Profit = SUMX(retail_sales, retail_sales[quantity] * (retail_sales[unit_price] - retail_sales[unit_cost]))
Transactions = COUNTROWS(retail_sales)
Average Transaction Value = DIVIDE([Total Revenue], [Transactions])
Profit Margin = DIVIDE([Total Profit], [Total Revenue])
```

4. Format currency measures as SEK and margin as percentage. Add four cards (revenue, profit, transactions, average transaction value), a category revenue bar chart, a monthly revenue line chart (use year and month of sale_date), a city revenue bar chart and city/category slicers.
5. Compare unfiltered totals with the README. Save the PBIX locally, then upload it and a screenshot after building and checking the report. No finished PBIX is included in this starter.
