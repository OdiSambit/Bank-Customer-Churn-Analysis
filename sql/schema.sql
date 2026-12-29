DROP TABLE IF EXISTS customer_churn;
DROP TABLE IF EXISTS account_details;
DROP TABLE IF EXISTS customers;
CREATE TABLE customers (CustomerId INTEGER PRIMARY KEY, Geography TEXT, Gender TEXT, Age INTEGER,
  Tenure INTEGER, CreditScore INTEGER, EstimatedSalary REAL);
CREATE TABLE account_details (CustomerId INTEGER PRIMARY KEY, Balance REAL, NumOfProducts INTEGER,
  HasCrCard INTEGER, IsActiveMember INTEGER, FOREIGN KEY (CustomerId) REFERENCES customers(CustomerId));
CREATE TABLE customer_churn (CustomerId INTEGER PRIMARY KEY, Exited INTEGER,
  FOREIGN KEY (CustomerId) REFERENCES customers(CustomerId));
