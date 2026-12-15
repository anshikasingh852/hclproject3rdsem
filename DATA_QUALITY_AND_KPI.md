# Data Quality and KPI Definitions

## Data quality checks
- Parse expense_date as a date; rows with invalid dates are excluded by the Python script.
- Convert amount to numeric; missing/non-numeric amounts and negative amounts are excluded.
- Replace blank category values with `Uncategorised`.
- Remove duplicate expense records using date, category, subcategory, amount, payment mode and description.
- Refunds should be represented as a separate negative-value transaction only if the project rules are extended. The starter script currently excludes negative amounts; document this limitation if demonstrating refunds.

## KPI definitions
- Total Spend: sum of valid expense amounts.
- Monthly Spend: sum of valid expenses grouped by calendar month.
- Budget Variance: Monthly Spend minus Monthly Budget.
- Budget Status: `OVER BUDGET` when Monthly Spend is greater than the budget; otherwise `Within Budget`.
- Category Spend: sum of valid expense amounts for each category.
- Average Expense: Total Spend divided by count of valid expense records.

## Acceptance checks from the project brief
- Monthly totals should reconcile between the source CSV, Oracle query and Power BI.
- Budget breach should be flagged by the PL/SQL procedure.
- Dashboard should include a category pie/donut chart and a monthly trend line.
