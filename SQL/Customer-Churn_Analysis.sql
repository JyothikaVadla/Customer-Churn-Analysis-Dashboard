CREATE DATABASE customer_churn;
USE customer_churn;
SELECT DATABASE();
CREATE TABLE customers (
    customerID VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(30),
    InternetService VARCHAR(30),
    OnlineSecurity VARCHAR(30),
    OnlineBackup VARCHAR(30),
    DeviceProtection VARCHAR(30),
    TechSupport VARCHAR(30),
    StreamingTV VARCHAR(30),
    StreamingMovies VARCHAR(30),
    Contract VARCHAR(30),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(50),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges DECIMAL(10,2),
    Churn VARCHAR(5)
);
DESCRIBE customers;
SHOW TABLES;
DESCRIBE customers;
SELECT DATABASE();
CREATE TABLE customers (
    customerID VARCHAR(20) PRIMARY KEY,
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(30),
    InternetService VARCHAR(30),
    OnlineSecurity VARCHAR(30),
    OnlineBackup VARCHAR(30),
    DeviceProtection VARCHAR(30),
    TechSupport VARCHAR(30),
    StreamingTV VARCHAR(30),
    StreamingMovies VARCHAR(30),
    Contract VARCHAR(30),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(50),
    MonthlyCharges DECIMAL(10 , 2 ),
    TotalCharges DECIMAL(10 , 2 ),
    Churn VARCHAR(5)
);
SHOW TABLES;
USE customer_churn;
SHOW TABLES;
SELECT COUNT(*) AS total_customers
FROM customers;
SELECT COUNT(*) AS churned_customers
FROM customers
WHERE Churn = 'Yes';
SELECT 
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers;
SELECT COUNT(*) AS active_customers
FROM customers
WHERE Churn = 'No';
SELECT 
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS retention_rate
FROM customers;
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY Contract
ORDER BY churn_rate DESC;
SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY InternetService
ORDER BY churn_rate DESC;
SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 36 THEN '25-36 Months'
        WHEN tenure <= 48 THEN '37-48 Months'
        WHEN tenure <= 60 THEN '49-60 Months'
        ELSE '61+ Months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY tenure_group
ORDER BY
    CASE tenure_group
        WHEN '0-12 Months' THEN 1
        WHEN '13-24 Months' THEN 2
        WHEN '25-36 Months' THEN 3
        WHEN '37-48 Months' THEN 4
        WHEN '49-60 Months' THEN 5
        WHEN '61+ Months' THEN 6
    END;
    SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges < 70 THEN 'Medium'
        ELSE 'High'
    END AS charge_category,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY charge_category
ORDER BY churn_rate DESC;
SELECT
    Contract,
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY Contract, InternetService
HAVING COUNT(*) >= 100
   AND
   SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) > 30
ORDER BY churn_rate DESC;
SELECT
    customerID,
    Contract,
    InternetService,
    tenure,
    MonthlyCharges,
    TotalCharges
FROM customers
WHERE Churn = 'Yes'
  AND TotalCharges > (
      SELECT AVG(TotalCharges)
      FROM customers
  )
ORDER BY TotalCharges DESC;
SELECT AVG(TotalCharges)
FROM customers
SELECT
    c.customerID,
    c.Contract,
    c.MonthlyCharges,
    c.Churn
FROM customers c
JOIN (
    SELECT
        Contract,
        AVG(MonthlyCharges) AS avg_monthly_charge
    FROM customers
    GROUP BY Contract
) avg_contract
    ON c.Contract = avg_contract.Contract
WHERE c.MonthlyCharges > avg_contract.avg_monthly_charge
ORDER BY c.MonthlyCharges DESC;
SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges,
    Churn,
    CASE
        WHEN Churn = 'Yes'
             AND tenure <= 12
             AND Contract = 'Month-to-month'
            THEN 'High Risk'

        WHEN Churn = 'Yes'
             AND (tenure <= 24 OR Contract = 'Month-to-month')
            THEN 'Medium Risk'

        WHEN Churn = 'No'
            THEN 'Low Risk'

        ELSE 'Medium Risk'
    END AS risk_category
FROM customers
SELECT
    risk_category,
    COUNT(*) AS customer_count
FROM (
    SELECT
        customerID,
        Churn,
        tenure,
        Contract,
        CASE
            WHEN Churn = 'Yes'
                 AND tenure <= 12
                 AND Contract = 'Month-to-month'
                THEN 'High Risk'

            WHEN Churn = 'Yes'
                 AND (tenure <= 24 OR Contract = 'Month-to-month')
                THEN 'Medium Risk'

            WHEN Churn = 'No'
                THEN 'Low Risk'

            ELSE 'Medium Risk'
        END AS risk_category
    FROM customers
) AS customer_risk
GROUP BY risk_category
ORDER BY customer_count DESC;
SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges,
    TotalCharges,
    Churn,
    RANK() OVER (
        ORDER BY TotalCharges DESC
    ) AS revenue_rank
FROM customers;
SELECT *
FROM (
    SELECT
        customerID,
        Contract,
        tenure,
        MonthlyCharges,
        TotalCharges,
        Churn,
        RANK() OVER (
            ORDER BY TotalCharges DESC
        ) AS revenue_rank
    FROM customers
) AS ranked_customers
WHERE revenue_rank <= 10;
SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges,
    TotalCharges,
    Churn,
    ROW_NUMBER() OVER (
        PARTITION BY Contract
        ORDER BY TotalCharges DESC
    ) AS customer_rank
FROM customers;
SELECT *
FROM (
    SELECT
        customerID,
        Contract,
        tenure,
        MonthlyCharges,
        TotalCharges,
        Churn,
        ROW_NUMBER() OVER (
            PARTITION BY Contract
            ORDER BY TotalCharges DESC
        ) AS customer_rank
    FROM customers
) AS ranked_customers
WHERE customer_rank <= 3
ORDER BY Contract, customer_rank;
SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges,
    TotalCharges,
    Churn
FROM customers
WHERE Churn = 'Yes'
ORDER BY TotalCharges DESC
LIMIT 20;
SELECT
    Contract,
    COUNT(*) AS churned_customers,
    ROUND(SUM(TotalCharges), 2) AS lost_customer_value,
    ROUND(AVG(TotalCharges), 2) AS avg_lost_customer_value
FROM customers
WHERE Churn = 'Yes'
GROUP BY Contract
ORDER BY lost_customer_value DESC;
WITH contract_churn AS (
    SELECT
        Contract,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers
    FROM customers
    GROUP BY Contract
)
SELECT
    Contract,
    total_customers,
    churned_customers,
    ROUND(
        100.0 * churned_customers / total_customers,
        2
    ) AS churn_rate
FROM contract_churn
ORDER BY churn_rate DESC;
WITH customer_risk AS (
    SELECT
        customerID,
        Contract,
        Churn,
        tenure,
        CASE
            WHEN Churn = 'Yes'
                 AND tenure <= 12
                 AND Contract = 'Month-to-month'
                THEN 'High Risk'
            WHEN Churn = 'Yes'
                 AND (tenure <= 24 OR Contract = 'Month-to-month')
                THEN 'Medium Risk'
            WHEN Churn = 'No'
                THEN 'Low Risk'
            ELSE 'Medium Risk'
        END AS risk_category
    FROM customers
)
SELECT
    Contract,
    risk_category,
    COUNT(*) AS customer_count
FROM customer_risk
GROUP BY Contract, risk_category
ORDER BY Contract, customer_count DESC;
WITH contract_churn AS (
    SELECT
        Contract,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
        ROUND(
            100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            / COUNT(*),
            2
        ) AS churn_rate
    FROM customers
    GROUP BY Contract
)
SELECT
    Contract,
    total_customers,
    churned_customers,
    churn_rate,
    LAG(churn_rate) OVER (
        ORDER BY churn_rate DESC
    ) AS previous_churn_rate,
    ROUND(
        churn_rate - LAG(churn_rate) OVER (
            ORDER BY churn_rate DESC
        ),
        2
    ) AS difference_from_previous
FROM contract_churn
ORDER BY churn_rate DESC;
WITH contract_churn AS (
    SELECT
        Contract,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
        ROUND(
            100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            / COUNT(*),
            2
        ) AS churn_rate
    FROM customers
    GROUP BY Contract
)
SELECT
    Contract,
    total_customers,
    churned_customers,
    churn_rate,
    RANK() OVER (
        ORDER BY churn_rate DESC
    ) AS churn_risk_rank
FROM contract_churn;
CREATE OR REPLACE VIEW customer_churn_analysis AS
SELECT
    customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents,
    tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    MonthlyCharges,
    TotalCharges,
    Churn,

    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 36 THEN '25-36 Months'
        WHEN tenure <= 48 THEN '37-48 Months'
        WHEN tenure <= 60 THEN '49-60 Months'
        ELSE '61+ Months'
    END AS tenure_group,

    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges < 70 THEN 'Medium'
        ELSE 'High'
    END AS charge_category,

    CASE
        WHEN Churn = 'Yes'
             AND tenure <= 12
             AND Contract = 'Month-to-month'
            THEN 'High Risk'

        WHEN Churn = 'Yes'
             AND (tenure <= 24 OR Contract = 'Month-to-month')
            THEN 'Medium Risk'

        WHEN Churn = 'No'
            THEN 'Low Risk'

        ELSE 'Medium Risk'
    END AS risk_category,

    CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END AS churn_flag
FROM customers;
SELECT *
FROM customer_churn_analysis
LIMIT 10;
SELECT COUNT(*) AS total_customers
FROM customer_churn_analysis;
SELECT
    risk_category,
    COUNT(*) AS customers
FROM customer_churn_analysis
GROUP BY risk_category
ORDER BY customers DESC;