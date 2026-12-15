-- Run this script in Oracle SQL Developer.
CREATE TABLE expenses (
    expense_id NUMBER PRIMARY KEY,
    expense_date DATE NOT NULL,
    category VARCHAR2(50) DEFAULT 'Uncategorised',
    subcategory VARCHAR2(60),
    amount NUMBER(10,2) NOT NULL CHECK (amount >= 0),
    payment_mode VARCHAR2(20),
    description VARCHAR2(200)
);

CREATE TABLE monthly_budget (
    budget_month VARCHAR2(7) PRIMARY KEY, -- YYYY-MM
    budget_amount NUMBER(10,2) NOT NULL CHECK (budget_amount >= 0)
);
