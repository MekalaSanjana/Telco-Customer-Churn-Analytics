-- Step 1: create the database
CREATE DATABASE IF NOT EXISTS excel_analysis;
USE excel_analysis;

-- Step 2: import Dataset/Telco_Customer_Churn.csv with the MySQL Workbench
-- Table Data Import Wizard. Name the table: telco_customer_churn_cleaned
-- Set TotalCharges as TEXT, because 11 rows are blank.

-- Step 3: check the import (expected: 7043)
SELECT COUNT(*) AS Total_Rows FROM telco_customer_churn_cleaned;

-- Next: run data_cleaning.sql, then business_analysis.sql
