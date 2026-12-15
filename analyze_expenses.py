"""Clean expense data and create summary CSV files for the dashboard."""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data"
OUT = ROOT / "reports"
OUT.mkdir(exist_ok=True)

expenses = pd.read_csv(DATA / "expenses.csv")
budgets = pd.read_csv(DATA / "monthly_budget.csv")

# Standardise values and validate records.
expenses["expense_date"] = pd.to_datetime(expenses["expense_date"], errors="coerce")
expenses["category"] = expenses["category"].fillna("Uncategorised").astype(str).str.strip()
expenses["amount"] = pd.to_numeric(expenses["amount"], errors="coerce")
invalid = expenses[expenses["expense_date"].isna() | expenses["amount"].isna() | (expenses["amount"] < 0)]
clean = expenses.drop(invalid.index).drop_duplicates(
    subset=["expense_date", "category", "subcategory", "amount", "payment_mode", "description"]
).copy()
clean["month"] = clean["expense_date"].dt.strftime("%Y-%m")

monthly = clean.groupby("month", as_index=False)["amount"].sum().rename(columns={"amount":"total_spend"})
monthly = monthly.merge(budgets, on="month", how="left")
monthly["budget_amount"] = monthly["budget_amount"].fillna(0)
monthly["budget_status"] = monthly.apply(
    lambda r: "OVER BUDGET" if r["total_spend"] > r["budget_amount"] else "Within Budget", axis=1
)
category = clean.groupby("category", as_index=False)["amount"].sum().rename(columns={"amount":"total_spend"})
payment = clean.groupby("payment_mode", as_index=False)["amount"].sum().rename(columns={"amount":"total_spend"})

clean.to_csv(OUT / "clean_expenses.csv", index=False)
monthly.to_csv(OUT / "monthly_summary.csv", index=False)
category.to_csv(OUT / "category_summary.csv", index=False)
payment.to_csv(OUT / "payment_mode_summary.csv", index=False)

total = clean["amount"].sum()
print(f"Input rows: {len(expenses)}")
print(f"Clean rows: {len(clean)}")
print(f"Invalid rows removed: {len(invalid)}")
print(f"Duplicate rows removed: {len(expenses) - len(invalid) - len(clean)}")
print(f"Total recorded expense: ₹{total:,.2f}")
print("\\nMonthly summary:")
print(monthly.to_string(index=False))
print(f"\\nOutput files saved in: {OUT}")
