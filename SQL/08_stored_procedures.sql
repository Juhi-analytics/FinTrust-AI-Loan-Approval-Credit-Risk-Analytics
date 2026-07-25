/*
=========================================================
Module 08 : Stored Procedures
=========================================================
*/

USE loan_approval;

DELIMITER $$

-- =====================================================
-- Customer Profile
-- =====================================================

CREATE PROCEDURE GetCustomerProfile(
IN app_id VARCHAR(30)
)

BEGIN

SELECT *

FROM vw_customer_profile

WHERE Application_ID=app_id;

END $$

-- =====================================================
-- High Risk Customers
-- =====================================================

CREATE PROCEDURE GetHighRiskCustomers()

BEGIN

SELECT *

FROM vw_credit_risk

WHERE Risk_Category='High Risk';

END $$

-- =====================================================
-- Executive Dashboard
-- =====================================================

CREATE PROCEDURE DashboardKPIs()

BEGIN

SELECT *

FROM vw_executive_dashboard;

END $$

DELIMITER ;



CALL DashboardKPIs();

CALL GetHighRiskCustomers();

CALL GetCustomerProfile('APP100001');

