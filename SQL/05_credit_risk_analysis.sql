/*
=========================================================
FinTrust AI – Loan Approval & Credit Risk Analytics
Module 05 : Credit Risk Analysis
Author : Juhi Lokhande
=========================================================
*/

USE loan_approval;

-- =====================================================
-- 1. Credit Score Distribution
-- =====================================================

SELECT

CASE

WHEN Credit_Score < 550 THEN 'Poor'

WHEN Credit_Score BETWEEN 550 AND 649 THEN 'Fair'

WHEN Credit_Score BETWEEN 650 AND 749 THEN 'Good'

WHEN Credit_Score BETWEEN 750 AND 850 THEN 'Excellent'

ELSE 'Exceptional'

END AS Credit_Score_Category,

COUNT(*) AS Customers

FROM loan_applications

GROUP BY Credit_Score_Category

ORDER BY Customers DESC;


-- =====================================================
-- 2. Loan Approval by Credit Score Category
-- =====================================================

SELECT

CASE

WHEN Credit_Score < 550 THEN 'Poor'

WHEN Credit_Score BETWEEN 550 AND 649 THEN 'Fair'

WHEN Credit_Score BETWEEN 650 AND 749 THEN 'Good'

WHEN Credit_Score BETWEEN 750 AND 850 THEN 'Excellent'

ELSE 'Exceptional'

END AS Credit_Score_Category,

Loan_Status,

COUNT(*) AS Applications

FROM loan_applications

GROUP BY Credit_Score_Category, Loan_Status

ORDER BY Credit_Score_Category;


-- =====================================================
-- 3. Debt-to-Income Ratio Distribution
-- =====================================================

SELECT

CASE

WHEN Debt_to_Income < 20 THEN 'Low Risk'

WHEN Debt_to_Income BETWEEN 20 AND 35 THEN 'Moderate Risk'

WHEN Debt_to_Income BETWEEN 35 AND 50 THEN 'High Risk'

ELSE 'Very High Risk'

END AS DTI_Category,

COUNT(*) AS Customers

FROM loan_applications

GROUP BY DTI_Category

ORDER BY Customers DESC;


-- =====================================================
-- 4. Loan Approval by Debt-to-Income Ratio
-- =====================================================

SELECT

CASE

WHEN Debt_to_Income < 20 THEN 'Low Risk'

WHEN Debt_to_Income BETWEEN 20 AND 35 THEN 'Moderate Risk'

WHEN Debt_to_Income BETWEEN 35 AND 50 THEN 'High Risk'

ELSE 'Very High Risk'

END AS DTI_Category,

Loan_Status,

COUNT(*) AS Applications

FROM loan_applications

GROUP BY DTI_Category, Loan_Status

ORDER BY DTI_Category;


-- =====================================================
-- 5. Customers with Previous Loan Defaults
-- =====================================================

SELECT

Loan_Defaults,

COUNT(*) AS Customers

FROM loan_applications

GROUP BY Loan_Defaults

ORDER BY Loan_Defaults DESC;


-- =====================================================
-- 6. Customers with Missed Payments
-- =====================================================

SELECT

Missed_Payments,

COUNT(*) AS Customers

FROM loan_applications

GROUP BY Missed_Payments

ORDER BY Missed_Payments DESC;


-- =====================================================
-- 7. Existing Loan Analysis
-- =====================================================

SELECT

Existing_Loans,

COUNT(*) AS Customers,

ROUND(AVG(Existing_Loan_Amount),2) AS Avg_Loan

FROM loan_applications

GROUP BY Existing_Loans

ORDER BY Existing_Loans;


-- =====================================================
-- 8. Credit Card Utilization Analysis
-- =====================================================

SELECT

CASE

WHEN Credit_Card_Utilization < 30 THEN 'Excellent'

WHEN Credit_Card_Utilization BETWEEN 30 AND 50 THEN 'Good'

WHEN Credit_Card_Utilization BETWEEN 50 AND 75 THEN 'Moderate'

ELSE 'High Utilization'

END AS Utilization_Level,

COUNT(*) AS Customers

FROM loan_applications

GROUP BY Utilization_Level

ORDER BY Customers DESC;


-- =====================================================
-- 9. Average Credit Score by Loan Status
-- =====================================================

SELECT

Loan_Status,

ROUND(AVG(Credit_Score),2) AS Avg_Credit_Score

FROM loan_applications

GROUP BY Loan_Status;


-- =====================================================
-- 10. Average DTI by Loan Status
-- =====================================================

SELECT

Loan_Status,

ROUND(AVG(Debt_to_Income),2) AS Avg_DTI

FROM loan_applications

GROUP BY Loan_Status;


-- =====================================================
-- 11. Average Interest Rate by Loan Status
-- =====================================================

SELECT

Loan_Status,

ROUND(AVG(Interest_Rate),2) AS Avg_Interest_Rate

FROM loan_applications

GROUP BY Loan_Status;


-- =====================================================
-- 12. Average Loan Amount by Loan Status
-- =====================================================

SELECT

Loan_Status,

ROUND(AVG(Loan_Amount),2) AS Avg_Loan

FROM loan_applications

GROUP BY Loan_Status;


-- =====================================================
-- 13. Top 20 High-Risk Customers
-- =====================================================

SELECT

Application_ID,

Credit_Score,

Debt_to_Income,

Loan_Defaults,

Missed_Payments,

Existing_Loans,

Credit_Card_Utilization,

Loan_Status

FROM loan_applications

ORDER BY

Loan_Defaults DESC,

Missed_Payments DESC,

Debt_to_Income DESC,

Credit_Card_Utilization DESC

LIMIT 20;


-- =====================================================
-- 14. Risk Segmentation
-- =====================================================

SELECT

CASE

WHEN Credit_Score >= 750
AND Debt_to_Income < 30
AND Loan_Defaults = 0
AND Missed_Payments = 0

THEN 'Low Risk'

WHEN Credit_Score >=650
AND Debt_to_Income <40

THEN 'Medium Risk'

ELSE 'High Risk'

END AS Risk_Category,

COUNT(*) AS Customers

FROM loan_applications

GROUP BY Risk_Category

ORDER BY Customers DESC;


-- =====================================================
-- 15. Loan Approval by Risk Category
-- =====================================================

SELECT

CASE

WHEN Credit_Score >=750
AND Debt_to_Income<30
AND Loan_Defaults=0
AND Missed_Payments=0

THEN 'Low Risk'

WHEN Credit_Score>=650
AND Debt_to_Income<40

THEN 'Medium Risk'

ELSE 'High Risk'

END AS Risk_Category,

Loan_Status,

COUNT(*) AS Applications

FROM loan_applications

GROUP BY Risk_Category,Loan_Status

ORDER BY Risk_Category;


/*
=========================================================
Business Insights
=========================================================

✔ Customers with higher credit scores have a
significantly higher loan approval rate.

✔ Debt-to-Income Ratio is one of the strongest
indicators of creditworthiness.

✔ Previous loan defaults and missed payments
substantially increase lending risk.

✔ High credit card utilization is associated with
greater financial stress and elevated default risk.

✔ Existing loan obligations directly influence
approval decisions.

✔ Risk segmentation enables banks to identify
Low, Medium, and High Risk customers for
underwriting, pricing, and portfolio monitoring.

✔ These insights provide the foundation for the
Machine Learning loan approval prediction model
and executive Credit Risk Dashboard.

=========================================================
*/