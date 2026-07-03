create  database churnDB;
use churnDB;
create table Customers (
customerID VARCHAR(20),
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(20),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(20),
    Churn VARCHAR(5)
    );
    -- to check the folder path
SHOW VARIABLES LIKE 'secure_file_priv';
ALTER TABLE Customers
ADD COLUMN Contract VARCHAR(20),
ADD COLUMN PaymentMethod VARCHAR(50),
ADD COLUMN MonthlyCharges DECIMAL(10,2),
ADD COLUMN TotalCharges DECIMAL(10,2);

drop table Customers;
CREATE TABLE Customers (
    customerID VARCHAR(20),
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(20),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(20),
    OnlineBackup VARCHAR(20),
    DeviceProtection VARCHAR(20),
    TechSupport VARCHAR(20),
    StreamingTV VARCHAR(20),
    StreamingMovies VARCHAR(20),
    Contract VARCHAR(20),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(50),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges VARCHAR(20),
    Churn VARCHAR(5)
);
-- to load the data manually 
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/WA_Fn-UseC_-Telco-Customer-Churn.csv'
INTO TABLE Customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customerID, gender, SeniorCitizen, Partner, Dependents, tenure, PhoneService, MultipleLines, InternetService, OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV, StreamingMovies, Contract, PaperlessBilling, PaymentMethod, MonthlyCharges, TotalCharges, Churn);


-- to verify the uploaded data 
select * from customers
limit 5;
select count(*) from customers;

-- to find basic outputs
--- churn distribution 
select Churn, count(*) as count 
from customers
group by churn;

---- average tenure by churn
SELECT Churn, AVG(tenure) AS AvgTenure
FROM Customers
GROUP BY Churn;

--- churn by gender 
select churn , gender ,count(*) 
from customers
group by churn , gender;

-- Churn by contract type
SELECT Contract, Churn, COUNT(*) AS Count
FROM Customers
GROUP BY Contract, Churn;

-- churn vs monthly charge
SELECT Churn, AVG(MonthlyCharges) AS AvgMonthlyCharges
FROM Customers
GROUP BY Churn;
  -- churn by internet service 
  select  InternetService, churn , count(*) as count from customers
  group by  InternetService,churn;
  
  -- Churn by Payment Method
   select  Paymentmethod, churn , count(*) as count from customers
   group by paymentmethod,churn;
 
 ---- Churn by Senior Citizen
 
SELECT SeniorCitizen, Churn, COUNT(*) AS Count
FROM Customers
GROUP BY SeniorCitizen, Churn;

---- Churn by Streaming Services
SELECT StreamingTV, Churn, COUNT(*) AS Count
FROM Customers
GROUP BY StreamingTV, Churn;

SELECT StreamingMovies, Churn, COUNT(*) AS Count
FROM Customers
GROUP BY StreamingMovies, Churn;

-- Churn vs Total Charges
SELECT Churn, AVG(TotalCharges) AS AvgTotalCharges
FROM Customers
GROUP BY Churn;









