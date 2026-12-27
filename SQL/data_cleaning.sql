USE excel_analysis;

-- 1. Look for duplicate customer IDs (expected: no rows)
SELECT customerID, COUNT(*) AS Duplicate_Count
FROM telco_customer_churn_cleaned
GROUP BY customerID
HAVING COUNT(*) > 1;

-- 2. Create the final table with one row per customer
CREATE TABLE IF NOT EXISTS telco_customer_churn_final AS
SELECT *
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY customerID ORDER BY customerID) AS rn
    FROM telco_customer_churn_cleaned
) AS ranked
WHERE rn = 1;

-- 3. Verify (both numbers should be 7043)
SELECT COUNT(*) AS Total_Rows, COUNT(DISTINCT customerID) AS Unique_Customers
FROM telco_customer_churn_final;
