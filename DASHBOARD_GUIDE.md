# Power BI Dashboard Guide

Power BI Desktop is required to create and save the `.pbix` file. This project
includes the cleaned CSV outputs and this build guide; a PBIX file is not
generated automatically.

## Import
1. Run `python python/analyze_expenses.py`.
2. In Power BI Desktop choose **Get Data → Text/CSV**.
3. Import `reports/clean_expenses.csv`, `reports/monthly_summary.csv`,
   `reports/category_summary.csv`, and `reports/payment_mode_summary.csv`.

## Suggested visuals
- KPI cards: Total Spend, Number of Expenses, Average Expense.
- Line chart: `month` vs `total_spend` from monthly_summary.
- Donut chart: `category` vs `total_spend` from category_summary.
- Bar chart: `payment_mode` vs `total_spend`.
- Table: month, total_spend, budget_amount, budget_status.
- Slicers: month, category, payment_mode.

## Suggested measures (DAX)
```DAX
Total Spend = SUM(clean_expenses[amount])

Expense Count = COUNTROWS(clean_expenses)

Average Expense = AVERAGE(clean_expenses[amount])
```
Use the `monthly_summary` table for the monthly budget comparison visual.
