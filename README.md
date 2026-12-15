# Personal Expense Tracker and Budget Dashboard

**ABES 2nd Year B.Tech Data Analyst Project — Project No. 9**

## Objective
Analyse personal expenses by category and month, compare monthly spending with a
planned budget, and present the results in a Power BI dashboard.

## Tools
- Python 3
- pandas
- Oracle SQL / PL/SQL (Oracle Database and SQL Developer)
- Power BI Desktop

## Folder structure
- `data/` — fictional sample expense and budget CSV files
- `python/` — Python data cleaning and analysis script
- `oracle_sql/` — Oracle table, query, view and budget procedure scripts
- `powerbi/` — dashboard creation guide
- `reports/` — KPI and data-quality notes; generated summaries appear here

## Run the Python part
Open a terminal in this folder and run:

```bash
python -m pip install -r requirements.txt
python python/analyze_expenses.py
```

The script creates `clean_expenses.csv`, `monthly_summary.csv`,
`category_summary.csv`, and `payment_mode_summary.csv` inside `reports/`.

## Oracle setup
1. Open Oracle SQL Developer and connect to your database.
2. Run `oracle_sql/01_create_tables.sql`.
3. Import `data/expenses.csv` into `EXPENSES` using SQL Developer's Import Data
   wizard. Map `expense_date` to DATE (format `YYYY-MM-DD`).
4. Run `oracle_sql/02_sample_data.sql` to load the monthly budgets.
5. Run `oracle_sql/03_analysis_queries.sql` and `04_budget_check.sql`.
6. Enable DBMS Output and run `EXEC check_monthly_budget('2026-01');`.

**Note:** The CSV has an `expense_id` column and the Oracle table has the same
column. During import, map all seven columns in matching order.

## Power BI
Follow `powerbi/DASHBOARD_GUIDE.md`. Power BI Desktop is needed to create the
actual `.pbix` dashboard file; it is not included in this starter ZIP.

## Sample data note
All names and transactions are fictional sample data created for learning.
Replace them with your own permitted sample data if required by your instructor.

## Project limitations / next improvements
- This is an educational starter project, not a banking application.
- It does not connect to a real bank account.
- Add a user interface, edit/delete transactions, and refund handling only if
  required by the project scope.
