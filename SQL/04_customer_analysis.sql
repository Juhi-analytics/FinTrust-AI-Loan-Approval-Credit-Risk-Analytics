/*
=========================================================
FinTrust AI – Loan Approval & Credit Risk Analytics
Module 04 : Customer Analysis
Author : Juhi Lokhande
=========================================================
*/

USE loan_approval;

-- =====================================================
-- 1. Customer Distribution by Gender
-- =====================================================

SELECT
Gender,
COUNT(*) AS Total_Customers
FROM loan_applications
GROUP BY Gender
ORDER BY Total_Customers DESC;


-- =====================================================
-- 2. Loan Approval by Gender
-- =====================================================

SELECT
Gender,
Loan_Status,
COUNT(*) AS Applications
FROM loan_applications
GROUP BY Gender, Loan_Status
ORDER BY Gender;


-- =====================================================
-- 3. Customer Distribution by Marital Status
-- =====================================================

SELECT
Marital_Status,
COUNT(*) AS Customers
FROM loan_applications
GROUP BY Marital_Status
ORDER BY Customers DESC;


-- =====================================================
-- 4. Loan Approval by Marital Status
-- =====================================================

SELECT
Marital_Status,
Loan_Status,
COUNT(*) AS Applications
FROM loan_applications
GROUP BY Marital_Status, Loan_Status
ORDER BY Marital_Status;


-- =====================================================
-- 5. Customer Distribution by Education
-- =====================================================

SELECT
Education,
COUNT(*) AS Customers
FROM loan_applications
GROUP BY Education
ORDER BY Customers DESC;


-- =====================================================
-- 6. Loan Approval by Education
-- =====================================================

SELECT
Education,
Loan_Status,
COUNT(*) AS Applications
FROM loan_applications
GROUP BY Education, Loan_Status
ORDER BY Education;


-- =====================================================
-- 7. Customer Distribution by Employment Type
-- =====================================================

SELECT
Employment_Type,
COUNT(*) AS Customers
FROM loan_applications
GROUP BY Employment_Type
ORDER BY Customers DESC;


-- =====================================================
-- 8. Loan Approval by Employment Type
-- =====================================================

SELECT
Employment_Type,
Loan_Status,
COUNT(*) AS Applications
FROM loan_applications
GROUP BY Employment_Type, Loan_Status
ORDER BY Employment_Type;


-- =====================================================
-- 9. Average Income by Employment Type
-- =====================================================

SELECT
Employment_Type,
ROUND(AVG(Annual_Income),2) AS Avg_Annual_Income
FROM loan_applications
GROUP BY Employment_Type
ORDER BY Avg_Annual_Income DESC;


-- =====================================================
-- 10. Average Credit Score by Employment Type
-- =====================================================

SELECT
Employment_Type,
ROUND(AVG(Credit_Score),2) AS Avg_Credit_Score
FROM loan_applications
GROUP BY Employment_Type
ORDER BY Avg_Credit_Score DESC;


-- =====================================================
-- 11. Age Group Segmentation
-- =====================================================

SELECT

CASE

WHEN Age BETWEEN 18 AND 25 THEN '18-25'

WHEN Age BETWEEN 26 AND 35 THEN '26-35'

WHEN Age BETWEEN 36 AND 45 THEN '36-45'

WHEN Age BETWEEN 46 AND 55 THEN '46-55'

ELSE '56+'

END AS Age_Group,

COUNT(*) AS Customers

FROM loan_applications

GROUP BY Age_Group

ORDER BY Age_Group;


-- =====================================================
-- 12. Loan Approval by Age Group
-- =====================================================

SELECT

CASE

WHEN Age BETWEEN 18 AND 25 THEN '18-25'

WHEN Age BETWEEN 26 AND 35 THEN '26-35'

WHEN Age BETWEEN 36 AND 45 THEN '36-45'

WHEN Age BETWEEN 46 AND 55 THEN '46-55'

ELSE '56+'

END AS Age_Group,

Loan_Status,

COUNT(*) AS Applications

FROM loan_applications

GROUP BY Age_Group, Loan_Status

ORDER BY Age_Group;


-- =====================================================
-- 13. Income Segmentation
-- =====================================================

SELECT

CASE

WHEN Annual_Income < 500000 THEN 'Low Income'

WHEN Annual_Income BETWEEN 500000 AND 1000000 THEN 'Middle Income'

WHEN Annual_Income BETWEEN 1000001 AND 2000000 THEN 'Upper Middle'

ELSE 'High Income'

END AS Income_Group,

COUNT(*) AS Customers

FROM loan_applications

GROUP BY Income_Group

ORDER BY Customers DESC;


-- =====================================================
-- 14. Loan Approval by Income Group
-- =====================================================

SELECT

CASE

WHEN Annual_Income < 500000 THEN 'Low Income'

WHEN Annual_Income BETWEEN 500000 AND 1000000 THEN 'Middle Income'

WHEN Annual_Income BETWEEN 1000001 AND 2000000 THEN 'Upper Middle'

ELSE 'High Income'

END AS Income_Group,

Loan_Status,

COUNT(*) AS Applications

FROM loan_applications

GROUP BY Income_Group, Loan_Status

ORDER BY Income_Group;


-- =====================================================
-- 15. Customer Distribution by City Tier
-- =====================================================

SELECT
City_Tier,
COUNT(*) AS Customers
FROM loan_applications
GROUP BY City_Tier
ORDER BY City_Tier;


-- =====================================================
-- 16. Loan Approval by City Tier
-- =====================================================

SELECT
City_Tier,
Loan_Status,
COUNT(*) AS Applications
FROM loan_applications
GROUP BY City_Tier, Loan_Status
ORDER BY City_Tier;


-- =====================================================
-- 17. Top 10 Highest Income Customers
-- =====================================================

SELECT
Application_ID,
Annual_Income,
Credit_Score,
Loan_Status
FROM loan_applications
ORDER BY Annual_Income DESC
LIMIT 10;


-- =====================================================
-- 18. Top 10 Highest Credit Score Customers
-- =====================================================

SELECT
Application_ID,
Credit_Score,
Annual_Income,
Loan_Status
FROM loan_applications
ORDER BY Credit_Score DESC
LIMIT 10;


-- =====================================================
-- 19. Customer Profile Summary
-- =====================================================

SELECT

COUNT(*) AS Total_Customers,

ROUND(AVG(Age),1) AS Avg_Age,

ROUND(AVG(Annual_Income),2) AS Avg_Income,

ROUND(AVG(Credit_Score),2) AS Avg_Credit_Score,

ROUND(AVG(Years_at_Current_Job),2) AS Avg_Job_Tenure,

ROUND(AVG(Total_Work_Experience),2) AS Avg_Work_Experience

FROM loan_applications;


/*
=========================================================
Business Insights
=========================================================

✔ Identify the customer demographics contributing
  the highest number of approved loans.

✔ Compare approval rates across education,
  employment type, income groups, and age groups.

✔ Identify high-income and high-credit-score
  customer segments for premium banking products.

✔ Analyze customer distribution across city tiers
  to support branch expansion and regional marketing.

✔ These insights directly support customer acquisition,
  segmentation, credit policy optimization, and
  targeted marketing campaigns.

=========================================================
*/