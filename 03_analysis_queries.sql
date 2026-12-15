-- 1. Total spending
SELECT SUM(amount) AS total_spend FROM expenses;

-- 2. Category-wise spending
SELECT category, SUM(amount) AS total_spend
FROM expenses GROUP BY category ORDER BY total_spend DESC;

-- 3. Monthly spending
SELECT TO_CHAR(expense_date, 'YYYY-MM') AS month,
       SUM(amount) AS total_spend
FROM expenses
GROUP BY TO_CHAR(expense_date, 'YYYY-MM')
ORDER BY month;

-- 4. Monthly budget comparison
SELECT b.budget_month, NVL(e.total_spend, 0) AS total_spend,
       b.budget_amount,
       CASE WHEN NVL(e.total_spend, 0) > b.budget_amount
            THEN 'OVER BUDGET' ELSE 'Within Budget' END AS budget_status
FROM monthly_budget b
LEFT JOIN (
    SELECT TO_CHAR(expense_date, 'YYYY-MM') AS spend_month,
           SUM(amount) AS total_spend
    FROM expenses GROUP BY TO_CHAR(expense_date, 'YYYY-MM')
) e ON e.spend_month = b.budget_month
ORDER BY b.budget_month;

-- 5. Payment mode split
SELECT payment_mode, SUM(amount) AS total_spend
FROM expenses GROUP BY payment_mode ORDER BY total_spend DESC;

-- 6. View for Power BI / reporting
CREATE OR REPLACE VIEW vw_monthly_expense AS
SELECT TO_CHAR(expense_date, 'YYYY-MM') AS month,
       SUM(amount) AS total_spend
FROM expenses GROUP BY TO_CHAR(expense_date, 'YYYY-MM');
