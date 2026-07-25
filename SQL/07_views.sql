/*
=========================================================
FinTrust AI – Loan Approval & Credit Risk Analytics
Module 07 : SQL Views
=========================================================
*/

USE loan_approval;

-- =====================================================
-- 1. Executive Dashboard View
-- =====================================================

CREATE OR REPLACE VIEW vw_executive_dashboard AS

SELECT

COUNT(*) AS Total_Applications,

SUM(Loan_Status='Approved') AS Approved_Loans,

SUM(Loan_Status='Rejected') AS Rejected_Loans,

ROUND(100*SUM(Loan_Status='Approved')/COUNT(*),2) AS Approval_Rate,

ROUND(AVG(Loan_Amount),2) AS Avg_Loan_Amount,

ROUND(AVG(Annual_Income),2) AS Avg_Income,

ROUND(AVG(Credit_Score),2) AS Avg_Credit_Score,

ROUND(AVG(Interest_Rate),2) AS Avg_Interest_Rate

FROM loan_applications;

-- =====================================================
-- 2. Customer Profile View
-- =====================================================

CREATE OR REPLACE VIEW vw_customer_profile AS

SELECT

Application_ID,

Gender,

Age,

Age_Group,

Education,

Employment_Type,

Income_Band,

Annual_Income,

Credit_Category,

Risk_Category,

Loan_Status

FROM vw_feature_engineering;

-- =====================================================
-- 3. Credit Risk View
-- =====================================================

CREATE OR REPLACE VIEW vw_credit_risk AS

SELECT

Application_ID,

Credit_Score,

Credit_Category,

Debt_to_Income,

DTI_Category,

Loan_Defaults,

Missed_Payments,

Credit_Card_Utilization,

Risk_Category,

Loan_Status

FROM vw_feature_engineering;

-- =====================================================
-- 4. Loan Portfolio View
-- =====================================================

CREATE OR REPLACE VIEW vw_loan_portfolio AS

SELECT

Application_ID,

Loan_Purpose,

Loan_Amount,

Loan_Size,

Interest_Rate,

Loan_Tenure,

Collateral,

Loan_Status

FROM vw_feature_engineering;

-- =====================================================
-- 5. Power BI View
-- =====================================================

CREATE OR REPLACE VIEW vw_powerbi_dashboard AS

SELECT *

FROM vw_feature_engineering;


