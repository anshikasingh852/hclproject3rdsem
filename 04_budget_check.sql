-- Procedure: checks whether a supplied month has crossed its budget.
CREATE OR REPLACE PROCEDURE check_monthly_budget(p_month IN VARCHAR2) AS
    v_spend NUMBER(10,2);
    v_budget NUMBER(10,2);
BEGIN
    SELECT NVL(SUM(amount), 0)
      INTO v_spend
      FROM expenses
     WHERE TO_CHAR(expense_date, 'YYYY-MM') = p_month;

    SELECT budget_amount
      INTO v_budget
      FROM monthly_budget
     WHERE budget_month = p_month;

    IF v_spend > v_budget THEN
        DBMS_OUTPUT.PUT_LINE('OVER BUDGET: Spend=' || v_spend ||
                             ', Budget=' || v_budget);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Within Budget: Spend=' || v_spend ||
                             ', Budget=' || v_budget);
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No budget entry found for ' || p_month);
END;
/

-- Example:
SET SERVEROUTPUT ON;
EXEC check_monthly_budget('2026-01');
