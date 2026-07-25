/*
=========================================================
Module 09 : Triggers
=========================================================
*/

USE loan_approval;

DELIMITER $$

-- Prevent Negative Loan Amount

CREATE TRIGGER trg_validate_loan_amount

BEFORE INSERT

ON loan_applications

FOR EACH ROW

BEGIN

IF NEW.Loan_Amount<0 THEN

SIGNAL SQLSTATE '45000'

SET MESSAGE_TEXT='Loan Amount Cannot Be Negative';

END IF;

END$$

DELIMITER ;


