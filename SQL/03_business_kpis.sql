/*
=========================================================
FinTrust AI – Loan Approval & Credit Risk Analytics
Module 03 : Business KPI Dashboard
Author : Juhi Lokhande
=========================================================
*/

USE loan_approval;

-- =====================================================
-- 1. Total Loan Applications
-- =====================================================

SELECT
COUNT(*) AS Total_Applications
FROM loan_applications;


-- =====================================================
-- 2. Loan Approval Rate
-- =====================================================

SELECT

ROUND(
100 * SUM(Loan_Status='Approved')/COUNT(*),
2
) AS Approval_Rate

FROM loan_applications;


-- =====================================================
-- 3. Loan Rejection Rate
-- =====================================================

SELECT

ROUND(
100 * SUM(Loan_Status='Rejected')/COUNT(*),
2
) AS Rejection_Rate

FROM loan_applications;


-- =====================================================
-- 4. Total Approved Loans
-- =====================================================

SELECT

COUNT(*) AS Approved_Loans

FROM loan_applications

WHERE Loan_Status='Approved';


-- =====================================================
-- 5. Total Rejected Loans
-- =====================================================

SELECT

COUNT(*) AS Rejected_Loans

FROM loan_applications

WHERE Loan_Status='Rejected';


-- =====================================================
-- 6. Total Loan Portfolio
-- =====================================================

SELECT

ROUND(
SUM(Loan_Amount),2
) AS Total_Loan_Portfolio

FROM loan_applications

WHERE Loan_Status='Approved';


-- =====================================================
-- 7. Average Loan Amount
-- =====================================================

SELECT

ROUND(
AVG(Loan_Amount),2
) AS Average_Loan_Amount

FROM loan_applications;


-- =====================================================
-- 8. Maximum Loan Amount
-- =====================================================

SELECT

MAX(Loan_Amount) AS Maximum_Loan

FROM loan_applications;


-- =====================================================
-- 9. Minimum Loan Amount
-- =====================================================

SELECT

MIN(Loan_Amount) AS Minimum_Loan

FROM loan_applications;


-- =====================================================
-- 10. Average Annual Income
-- =====================================================

SELECT

ROUND(
AVG(Annual_Income),2
) AS Average_Annual_Income

FROM loan_applications;


-- =====================================================
-- 11. Average Monthly Income
-- =====================================================

SELECT

ROUND(
AVG(Monthly_Income),2
) AS Average_Monthly_Income

FROM loan_applications;


-- =====================================================
-- 12. Average Credit Score
-- =====================================================

SELECT

ROUND(
AVG(Credit_Score),2
) AS Average_Credit_Score

FROM loan_applications;


-- =====================================================
-- 13. Average Interest Rate
-- =====================================================

SELECT

ROUND(
AVG(Interest_Rate),2
) AS Average_Interest_Rate

FROM loan_applications;


-- =====================================================
-- 14. Average Debt-to-Income Ratio
-- =====================================================

SELECT

ROUND(
AVG(Debt_to_Income),2
) AS Average_DTI

FROM loan_applications;


-- =====================================================
-- 15. Average EMI
-- =====================================================

SELECT

ROUND(
AVG(Monthly_EMI),2
) AS Average_EMI

FROM loan_applications;


-- =====================================================
-- 16. Average Loan Tenure
-- =====================================================

SELECT

ROUND(
AVG(Loan_Tenure),2
) AS Average_Loan_Tenure

FROM loan_applications;


-- =====================================================
-- 17. Total Existing Loan Amount
-- =====================================================

SELECT

ROUND(
SUM(Existing_Loan_Amount),2
) AS Existing_Loan_Portfolio

FROM loan_applications;


-- =====================================================
-- 18. Total Customer Savings
-- =====================================================

SELECT

ROUND(
SUM(Savings),2
) AS Total_Savings

FROM loan_applications;


-- =====================================================
-- 19. Total Customer Investments
-- =====================================================

SELECT

ROUND(
SUM(Investments),2
) AS Total_Investments

FROM loan_applications;


-- =====================================================
-- 20. Total Bank Balance
-- =====================================================

SELECT

ROUND(
SUM(Bank_Balance),2
) AS Total_Bank_Balance

FROM loan_applications;


-- =====================================================
-- 21. Customers with Existing Loans
-- =====================================================

SELECT

COUNT(*) AS Customers_With_Existing_Loans

FROM loan_applications

WHERE Existing_Loans > 0;


-- =====================================================
-- 22. Customers with Loan Defaults
-- =====================================================

SELECT

COUNT(*) AS Loan_Default_Customers

FROM loan_applications

WHERE Loan_Defaults > 0;


-- =====================================================
-- 23. Customers with Missed Payments
-- =====================================================

SELECT

COUNT(*) AS Missed_Payment_Customers

FROM loan_applications

WHERE Missed_Payments > 0;


-- =====================================================
-- 24. Average Credit Card Utilization
-- =====================================================

SELECT

ROUND(
AVG(Credit_Card_Utilization),2
) AS Avg_Credit_Card_Utilization

FROM loan_applications;


-- =====================================================
-- 25. Executive KPI Summary
-- =====================================================

SELECT

COUNT(*) AS Total_Applications,

SUM(Loan_Status='Approved') AS Approved,

SUM(Loan_Status='Rejected') AS Rejected,

ROUND(100*SUM(Loan_Status='Approved')/COUNT(*),2) AS Approval_Rate,

ROUND(SUM(CASE
WHEN Loan_Status='Approved'
THEN Loan_Amount
ELSE 0
END),2) AS Approved_Loan_Portfolio,

ROUND(AVG(Loan_Amount),2) AS Avg_Loan,

ROUND(AVG(Credit_Score),2) AS Avg_Credit_Score,

ROUND(AVG(Annual_Income),2) AS Avg_Annual_Income,

ROUND(AVG(Interest_Rate),2) AS Avg_Interest_Rate

FROM loan_applications;


/*
=========================================================
Business Insights
=========================================================

✔ Total applications received

✔ Loan approval & rejection rates

✔ Total loan portfolio

✔ Average customer income

✔ Average credit score

✔ Average debt-to-income ratio

✔ Existing loan exposure

✔ Total customer savings & investments

✔ Executive-ready KPIs for Power BI Dashboard

=========================================================
*/