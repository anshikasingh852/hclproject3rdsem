```mermaid
erDiagram
    MONTHLY_BUDGET {
        VARCHAR2 budget_month PK
        NUMBER budget_amount
    }
    EXPENSES {
        NUMBER expense_id PK
        DATE expense_date
        VARCHAR2 category
        VARCHAR2 subcategory
        NUMBER amount
        VARCHAR2 payment_mode
        VARCHAR2 description
    }
```
Each expense is assigned to a calendar month for comparison with that month's budget.
The month relationship is derived from `expense_date` and `budget_month` (`YYYY-MM`).
