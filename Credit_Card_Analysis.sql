USE CreditCardAnalytics;
GO

SELECT TOP 10 *
FROM BankCustomers;

SELECT
    Attrition_Flag,
    COUNT(*) AS Customer_Count
FROM BankCustomers
GROUP BY Attrition_Flag;

SELECT
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1
        ELSE 0
    END) AS Attrited_Customers,
    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1.0
            ELSE 0
        END) * 100 / COUNT(*),
        2
    ) AS Attrition_Rate_Percent
FROM BankCustomers;

SELECT
    Gender,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1
        ELSE 0
    END) AS Attrited_Customers,
    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1.0
            ELSE 0
        END) * 100 / COUNT(*),
        2
    ) AS Attrition_Rate_Percent
FROM BankCustomers
GROUP BY Gender
ORDER BY Attrition_Rate_Percent DESC;


SELECT
    Income_Category,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1
        ELSE 0
    END) AS Attrited_Customers,
    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1.0
            ELSE 0
        END) * 100 / COUNT(*),
        2
    ) AS Attrition_Rate_Percent
FROM BankCustomers
GROUP BY Income_Category
ORDER BY Attrition_Rate_Percent DESC;


SELECT
    Months_Inactive_12_mon,
    COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1
        ELSE 0
    END) AS Attrited_Customers,
    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1.0
            ELSE 0
        END) * 100 / COUNT(*),
        2
    ) AS Attrition_Rate_Percent
FROM BankCustomers
GROUP BY Months_Inactive_12_mon
ORDER BY Months_Inactive_12_mon;


SELECT
    CASE
        WHEN Credit_Limit < 3000 THEN 'Low'
        WHEN Credit_Limit < 10000 THEN 'Medium'
        WHEN Credit_Limit < 20000 THEN 'High'
        ELSE 'Very High'
    END AS Credit_Limit_Segment,

    COUNT(*) AS Total_Customers,

    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1
        ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1.0
            ELSE 0
        END) * 100 / COUNT(*),
        2
    ) AS Attrition_Rate_Percent

FROM BankCustomers

GROUP BY
    CASE
        WHEN Credit_Limit < 3000 THEN 'Low'
        WHEN Credit_Limit < 10000 THEN 'Medium'
        WHEN Credit_Limit < 20000 THEN 'High'
        ELSE 'Very High'
    END

ORDER BY Attrition_Rate_Percent DESC;


SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Total_Trans_Amt), 2) AS Avg_Transaction_Amount,
    ROUND(AVG(Total_Trans_Ct), 2) AS Avg_Transaction_Count,
    ROUND(AVG(Total_Amt_Chng_Q4_Q1), 2) AS Avg_Amount_Change
FROM BankCustomers
GROUP BY Attrition_Flag
ORDER BY Attrition_Flag;


SELECT
    CASE
        WHEN Total_Trans_Ct < 50 THEN 'Low Engagement'
        WHEN Total_Trans_Ct <= 100 THEN 'Medium Engagement'
        ELSE 'High Engagement'
    END AS Engagement_Level,

    COUNT(*) AS Total_Customers,

    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1.0 ELSE 0
        END) * 100 / COUNT(*),
        2
    ) AS Attrition_Rate_Percent,

    ROUND(AVG(Months_Inactive_12_mon), 2) AS Avg_Inactive_Months

FROM BankCustomers

GROUP BY
    CASE
        WHEN Total_Trans_Ct < 50 THEN 'Low Engagement'
        WHEN Total_Trans_Ct <= 100 THEN 'Medium Engagement'
        ELSE 'High Engagement'
    END

ORDER BY Attrition_Rate_Percent DESC;

SELECT
    Attrition_Flag,
    COUNT(*) AS Customer_Count,
    AVG(Total_Trans_Ct) AS Avg_Transaction_Count
FROM BankCustomers
WHERE Months_Inactive_12_mon >= 3
GROUP BY Attrition_Flag;

SELECT
   
    Attrition_Flag,
    Months_Inactive_12_mon,
    Total_Trans_Ct,
    CASE
        WHEN Months_Inactive_12_mon >= 3
             AND Total_Trans_Ct < 50
            THEN 'High Risk'

        WHEN Months_Inactive_12_mon >= 2
             AND Total_Trans_Ct < 70
            THEN 'Medium Risk'

        ELSE 'Low Risk'
    END AS Customer_Risk_Category
FROM BankCustomers;


WITH AttritionAnalysis AS
(
    SELECT
        Months_Inactive_12_mon,
        COUNT(*) AS Total_Customers,
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) AS Attrited_Customers,
        ROUND(
            SUM(CASE
                WHEN Attrition_Flag = 'Attrited Customer'
                THEN 1.0 ELSE 0
            END) * 100 / COUNT(*),
            2
        ) AS Attrition_Rate
    FROM BankCustomers
    GROUP BY Months_Inactive_12_mon
)

SELECT *
FROM AttritionAnalysis
WHERE Attrition_Rate > 20
ORDER BY Attrition_Rate DESC;

SELECT
  
    Attrition_Flag,
    Total_Trans_Ct,
    RANK() OVER (
        ORDER BY Total_Trans_Ct DESC
    ) AS Customer_Rank,
    ROW_NUMBER() OVER (
        ORDER BY Total_Trans_Ct DESC
    ) AS Row_Num
FROM BankCustomers;

WITH CustomerRanking AS
(
    SELECT
        
        Attrition_Flag,
        Total_Trans_Ct,
        Total_Trans_Amt,
        ROW_NUMBER() OVER (
            ORDER BY Total_Trans_Ct DESC
        ) AS Customer_Rank
    FROM BankCustomers
)

SELECT *
FROM CustomerRanking
WHERE Customer_Rank <= 10
ORDER BY Customer_Rank;


SELECT
    
    Total_Trans_Amt,
    Total_Trans_Ct,
    Avg_Utilization_Ratio
INTO CustomerTransactions
FROM BankCustomers;

SELECT
    
    Total_Trans_Amt,
    Total_Trans_Ct,
    Avg_Utilization_Ratio
INTO CustomerTransactions
FROM BankCustomers;

SELECT TOP 5 *
FROM CustomerTransactions;

USE CreditCardAnalytics;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'BankCustomers'
ORDER BY ORDINAL_POSITION;

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'CustomerTransactions'
ORDER BY ORDINAL_POSITION;

SELECT TOP 5 *
FROM Customer_IDs;


USE CreditCardAnalytics;

SELECT
    COUNT(*) AS Total_IDs,
    MIN(CLIENTNUM) AS Minimum_ID,
    MAX(CLIENTNUM) AS Maximum_ID
FROM Customer_IDs;

SELECT COUNT(*) AS Total_Customers
FROM BankCustomers_Final;

USE CreditCardAnalytics;

SELECT TOP 5
    CLIENTNUM,
    Attrition_Flag,
    Customer_Age,
    Total_Trans_Amt,
    Total_Trans_Ct
FROM BankCustomers_Final;

SELECT
    CLIENTNUM,
    Total_Trans_Amt,
    Total_Trans_Ct,
    Avg_Utilization_Ratio
INTO CustomerTransactions_Final
FROM BankCustomers_Final;


SELECT
    B.CLIENTNUM,
    B.Attrition_Flag,
    B.Gender,
    B.Customer_Age,
    T.Total_Trans_Amt,
    T.Total_Trans_Ct,
    T.Avg_Utilization_Ratio
FROM BankCustomers_Final AS B
INNER JOIN CustomerTransactions_Final AS T
    ON B.CLIENTNUM = T.CLIENTNUM;


SELECT
    B.CLIENTNUM,
    B.Attrition_Flag,
    B.Gender,
    T.Total_Trans_Amt,
    T.Total_Trans_Ct
FROM BankCustomers_Final AS B
LEFT JOIN CustomerTransactions_Final AS T
    ON B.CLIENTNUM = T.CLIENTNUM;


SELECT
    CLIENTNUM,
    Attrition_Flag,
    Total_Trans_Ct
FROM BankCustomers_Final
WHERE Total_Trans_Ct >
(
    SELECT AVG(Total_Trans_Ct)
    FROM BankCustomers_Final
)
ORDER BY Total_Trans_Ct DESC;



SELECT
    COUNT(*) AS Total_Customers,

    SUM(CASE
        WHEN Education_Level IS NULL THEN 1
        ELSE 0
    END) AS Missing_Education,

    SUM(CASE
        WHEN Income_Category IS NULL THEN 1
        ELSE 0
    END) AS Missing_Income,

    SUM(CASE
        WHEN Credit_Limit IS NULL THEN 1
        ELSE 0
    END) AS Missing_Credit_Limit

FROM BankCustomers_Final;


SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Total_Trans_Ct), 2) AS Avg_Transaction_Count,
    ROUND(AVG(Total_Trans_Amt), 2) AS Avg_Transaction_Amount,
    ROUND(AVG(Avg_Utilization_Ratio), 2) AS Avg_Utilization
FROM BankCustomers_Final
GROUP BY Attrition_Flag
ORDER BY Attrition_Flag;



SELECT
    Months_Inactive_12_mon,
    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END
    ) AS Attrited_Customers,

    ROUND(
        SUM(
            CASE
                WHEN Attrition_Flag = 'Attrited Customer'
                THEN 1.0 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Attrition_Rate_Percent

FROM BankCustomers_Final
GROUP BY Months_Inactive_12_mon
ORDER BY Months_Inactive_12_mon;


SELECT
    CASE
        WHEN Credit_Limit >= 20000 THEN 'High Value'
        WHEN Credit_Limit >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Customer_Value_Segment,

    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END
    ) AS Attrited_Customers,

    ROUND(
        AVG(Total_Trans_Amt), 2
    ) AS Avg_Transaction_Amount

FROM BankCustomers_Final
GROUP BY
    CASE
        WHEN Credit_Limit >= 20000 THEN 'High Value'
        WHEN Credit_Limit >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END
ORDER BY Total_Customers DESC;