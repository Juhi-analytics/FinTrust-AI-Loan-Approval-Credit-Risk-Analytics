CREATE DATABASE loan_approval;
USE loan_approval;

CREATE TABLE loan_applications (

Application_ID VARCHAR(30) PRIMARY KEY,

Age INT,

Gender VARCHAR(20),

Marital_Status VARCHAR(20),

Education VARCHAR(50),

Dependents INT,

Residence_Type VARCHAR(20),

City_Tier INT,

Employment_Type VARCHAR(50),

Years_at_Current_Job INT,

Total_Work_Experience INT,

Monthly_Income DECIMAL(15,2),

Annual_Income DECIMAL(15,2),

Other_Income DECIMAL(15,2),

Existing_Loans INT,

Existing_Loan_Amount DECIMAL(15,2),

Monthly_EMI DECIMAL(15,2),

Debt_to_Income DECIMAL(10,2),

Savings DECIMAL(15,2),

Investments DECIMAL(15,2),

Bank_Balance DECIMAL(15,2),

Credit_Card_Utilization DECIMAL(10,2),

Number_of_Bank_Accounts INT,

Number_of_Credit_Cards INT,

Credit_Score DECIMAL(10,2),

Loan_Defaults INT,

Missed_Payments INT,

Tax_Return_Filed VARCHAR(10),

PAN_Verified VARCHAR(10),

Aadhaar_Verified VARCHAR(10),

Loan_Purpose VARCHAR(50),

Loan_Amount DECIMAL(15,2),

Loan_Tenure INT,

Interest_Rate DECIMAL(5,2),

Collateral VARCHAR(10),

Property_Value DECIMAL(15,2),

Collateral_Value DECIMAL(15,2),

Loan_to_Value DECIMAL(10,2),

Loan_Status VARCHAR(20)

);


SELECT COUNT(*)
FROM loan_applications;



SHOW TABLES;

DESCRIBE loan_applications;

