/*
=========================================================
FinTrust AI – Loan Approval & Credit Risk Analytics
Module 06 : Feature Engineering
Author : Juhi Lokhande
=========================================================
*/

USE loan_approval;

-- =====================================================
-- Create Feature Engineering View
-- =====================================================

DROP VIEW IF EXISTS vw_feature_engineering;

CREATE VIEW vw_feature_engineering AS

SELECT

Application_ID,

Age,

Gender,

Marital_Status,

Education,

Employment_Type,

Annual_Income,

Monthly_Income,

Credit_Score,

Debt_to_Income,

Loan_Amount,

Interest_Rate,

Existing_Loans,

Loan_Defaults,

Missed_Payments,

Credit_Card_Utilization,

Loan_Status,

-- =====================================================
-- Age Group
-- =====================================================

CASE

WHEN Age BETWEEN 18 AND 25 THEN '18-25'

WHEN Age BETWEEN 26 AND 35 THEN '26-35'

WHEN Age BETWEEN 36 AND 45 THEN '36-45'

WHEN Age BETWEEN 46 AND 55 THEN '46-55'

ELSE '56+'

END AS Age_Group,

-- =====================================================
-- Income Band
-- =====================================================

CASE

WHEN Annual_Income < 500000 THEN 'Low Income'

WHEN Annual_Income BETWEEN 500000 AND 1000000 THEN 'Middle Income'

WHEN Annual_Income BETWEEN 1000001 AND 2000000 THEN 'Upper Middle'

ELSE 'High Income'

END AS Income_Band,

-- =====================================================
-- Credit Score Category
-- =====================================================

CASE

WHEN Credit_Score < 550 THEN 'Poor'

WHEN Credit_Score BETWEEN 550 AND 649 THEN 'Fair'

WHEN Credit_Score BETWEEN 650 AND 749 THEN 'Good'

WHEN Credit_Score BETWEEN 750 AND 850 THEN 'Excellent'

ELSE 'Exceptional'

END AS Credit_Category,

-- =====================================================
-- Debt to Income Category
-- =====================================================

CASE

WHEN Debt_to_Income < 20 THEN 'Low Risk'

WHEN Debt_to_Income BETWEEN 20 AND 35 THEN 'Moderate Risk'

WHEN Debt_to_Income BETWEEN 35 AND 50 THEN 'High Risk'

ELSE 'Very High Risk'

END AS DTI_Category,

-- =====================================================
-- Credit Card Utilization Category
-- =====================================================

CASE

WHEN Credit_Card_Utilization < 30 THEN 'Excellent'

WHEN Credit_Card_Utilization BETWEEN 30 AND 50 THEN 'Good'

WHEN Credit_Card_Utilization BETWEEN 50 AND 75 THEN 'Moderate'

ELSE 'High'

END AS CC_Utilization_Category,

-- =====================================================
-- Existing Loan Flag
-- =====================================================

CASE

WHEN Existing_Loans > 0 THEN 'Yes'

ELSE 'No'

END AS Existing_Loan_Flag,

-- =====================================================
-- Default Flag
-- =====================================================

CASE

WHEN Loan_Defaults > 0 THEN 'Yes'

ELSE 'No'

END AS Default_Flag,

-- =====================================================
-- Missed Payment Flag
-- =====================================================

CASE

WHEN Missed_Payments > 0 THEN 'Yes'

ELSE 'No'

END AS Missed_Payment_Flag,

-- =====================================================
-- Loan Size
-- =====================================================

CASE

WHEN Loan_Amount < 500000 THEN 'Small'

WHEN Loan_Amount BETWEEN 500000 AND 1500000 THEN 'Medium'

WHEN Loan_Amount BETWEEN 1500001 AND 3000000 THEN 'Large'

ELSE 'Very Large'

END AS Loan_Size,

-- =====================================================
-- Overall Risk Category
-- =====================================================

CASE

WHEN Credit_Score >= 750
AND Debt_to_Income < 30
AND Loan_Defaults = 0
AND Missed_Payments = 0

THEN 'Low Risk'

WHEN Credit_Score >= 650
AND Debt_to_Income < 40

THEN 'Medium Risk'

ELSE 'High Risk'

END AS Risk_Category

FROM loan_applications;



SELECT *
FROM vw_feature_engineering
LIMIT 20;