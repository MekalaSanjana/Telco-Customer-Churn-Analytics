USE excel_analysis;

-- 1. Overall churn
SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final;


-- 2. Churn by Contract
SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY Contract
ORDER BY Churn_Rate DESC;


-- 3. Churn by Internet service
SELECT
    InternetService,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY InternetService
ORDER BY Churn_Rate DESC;


-- 4. Churn by Payment method
SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;


-- 5. Churn by Senior citizen (1 = Yes)
SELECT
    SeniorCitizen,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY SeniorCitizen
ORDER BY Churn_Rate DESC;


-- 6. Churn by Gender
SELECT
    gender,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY gender
ORDER BY Churn_Rate DESC;


-- 7. Churn by Partner
SELECT
    Partner,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY Partner
ORDER BY Churn_Rate DESC;


-- 8. Churn by Dependents
SELECT
    Dependents,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY Dependents
ORDER BY Churn_Rate DESC;


-- 9. Churn by tenure group
SELECT
    CASE WHEN tenure <= 12 THEN '0-1 Year'
         WHEN tenure <= 24 THEN '1-2 Years'
         WHEN tenure <= 48 THEN '2-4 Years'
         ELSE '4-6 Years' END AS Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY Tenure_Group
ORDER BY Churn_Rate DESC;


-- 10. Churn by monthly charges
SELECT
    CASE WHEN MonthlyCharges <= 30 THEN 'Low'
         WHEN MonthlyCharges <= 60 THEN 'Medium'
         WHEN MonthlyCharges <= 90 THEN 'High'
         ELSE 'Very High' END AS Charge_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY Charge_Group
ORDER BY Churn_Rate DESC;


-- 11. Contract and payment method
SELECT
    Contract,
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY Contract, PaymentMethod
HAVING COUNT(*) >= 50
ORDER BY Churn_Rate DESC;


-- 12. Support and security services
SELECT
    TechSupport,
    OnlineSecurity,
    OnlineBackup,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY TechSupport, OnlineSecurity, OnlineBackup
HAVING COUNT(*) >= 30
ORDER BY Churn_Rate DESC;


-- 13. High-risk segments
SELECT
    Contract,
    InternetService,
    CASE WHEN tenure <= 12 THEN '0-1 Year'
         WHEN tenure <= 24 THEN '1-2 Years'
         WHEN tenure <= 48 THEN '2-4 Years'
         ELSE '4-6 Years' END AS Tenure_Group,
    COUNT(*) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Churn_Rate
FROM telco_customer_churn_final
GROUP BY Contract, InternetService, Tenure_Group
HAVING COUNT(*) >= 30
ORDER BY Churn_Rate DESC;
