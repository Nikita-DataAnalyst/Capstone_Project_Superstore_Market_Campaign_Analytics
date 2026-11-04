-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS superstore_campaign_db;
USE superstore_campaign_db;

-- Step 2: Drop table if it already exists to avoid conflicts
DROP TABLE IF EXISTS customer_campaign_data;

-- Step 3: Create the main cleaned customer table with proper constraints
CREATE TABLE customer_campaign_data (
    Id INT PRIMARY KEY,
    Year_Birth INT NOT NULL,
    Education VARCHAR(50) NOT NULL,
    Marital_Status VARCHAR(50) NOT NULL,
    Income DECIMAL(10, 2) DEFAULT 0.00,
    Kidhome INT NOT NULL CHECK (Kidhome >= 0),
    Teenhome INT NOT NULL CHECK (Teenhome >= 0),
    Dt_Customer DATE NOT NULL,
    Recency INT NOT NULL CHECK (Recency >= 0),
    MntWines INT NOT NULL CHECK (MntWines >= 0),
    MntFruits INT NOT NULL CHECK (MntFruits >= 0),
    MntMeatProducts INT NOT NULL CHECK (MntMeatProducts >= 0),
    MntFishProducts INT NOT NULL CHECK (MntFishProducts >= 0),
    MntSweetProducts INT NOT NULL CHECK (MntSweetProducts >= 0),
    MntGoldProds INT NOT NULL CHECK (MntGoldProds >= 0),
    NumDealsPurchases INT NOT NULL CHECK (NumDealsPurchases >= 0),
    NumWebPurchases INT NOT NULL CHECK (NumWebPurchases >= 0),
    NumCatalogPurchases INT NOT NULL CHECK (NumCatalogPurchases >= 0),
    NumStorePurchases INT NOT NULL CHECK (NumStorePurchases >= 0),
    NumWebVisitsMonth INT NOT NULL CHECK (NumWebVisitsMonth >= 0),
    Response INT NOT NULL CHECK (Response IN (0, 1)),
    Complain INT NOT NULL CHECK (Complain IN (0, 1)),
    Income_Imputed INT DEFAULT 0 CHECK (Income_Imputed IN (0, 1))
);

-- Step 4: Import the cleaned superstore dataset (cleaned_superstore_data.csv) 
-- into the customer_campaign_data table with 2,236 clean records

-- Load the exported cleaned CSV data into the database table
-- Note: Handled via MySQL Table Data Import Wizard for 'cleaned_superstore_data.csv'

-- Verify total imported records (should be 2,236 rows)
SELECT COUNT(*) AS Total_Imported_Rows FROM customer_campaign_data;

-- Check for duplicate customer IDs to ensure uniqueness
SELECT Id, COUNT(*) AS Duplicate_Count
FROM customer_campaign_data
GROUP BY Id
HAVING COUNT(*) > 1;

-- Perform sanity checks on income and total spending columns
SELECT 
    MIN(Income_Imputed) AS Min_Income,
    MAX(Income_Imputed) AS Max_Income,
    ROUND(AVG(Income_Imputed), 2) AS Avg_Income,
    SUM(MntWines + MntFruits + MntMeatProducts + MntFishProducts + MntSweetProducts + MntGoldProds) AS Total_Overall_Spend
FROM customer_campaign_data;



-- Query 1: Calculate the overall campaign response rate and total customer count
SELECT 
    COUNT(*) AS Total_Customers,
    SUM(Response) AS Total_Responded,
    ROUND((SUM(Response) / COUNT(*)) * 100, 2) AS Response_Rate_Percentage
FROM customer_campaign_data;

-- Query 2: Campaign response rate broken down by customer Education level
SELECT 
    Education,
    COUNT(*) AS Total_Customers,
    SUM(Response) AS Responded_Customers,
    ROUND((SUM(Response) / COUNT(*)) * 100, 2) AS Response_Rate_Percentage
FROM customer_campaign_data
GROUP BY Education
ORDER BY Response_Rate_Percentage DESC;


-- Query 3: Query: Segmenting customers into proper income brackets and checking response rates
-- Query: Response rate based on actual Income brackets
SELECT 
    CASE 
        WHEN Income < 40000 THEN 'Low Income (<40k)'
        WHEN Income BETWEEN 40000 AND 80000 THEN 'Medium Income (40k-80k)'
        ELSE 'High Income (>80k)'
    END AS Income_Group,
    COUNT(*) AS Total_Customers,
    SUM(Response) AS Responded_Customers,
    ROUND((SUM(Response) / COUNT(*)) * 100, 2) AS Response_Rate_Percentage
FROM customer_campaign_data
GROUP BY Income_Group
ORDER BY Response_Rate_Percentage DESC;

-- Query 4: Total revenue/spending across different product categories
SELECT 
    SUM(MntWines) AS Total_Wines_Spend,
    SUM(MntFruits) AS Total_Fruits_Spend,
    SUM(MntMeatProducts) AS Total_Meat_Spend,
    SUM(MntFishProducts) AS Total_Fish_Spend,
    SUM(MntSweetProducts) AS Total_Sweets_Spend,
    SUM(MntGoldProds) AS Total_Gold_Spend
FROM customer_campaign_data;

-- Query 5: Campaign response rate broken down by Marital Status
SELECT 
    Marital_Status,
    COUNT(*) AS Total_Customers,
    SUM(Response) AS Responded_Customers,
    ROUND((SUM(Response) / COUNT(*)) * 100, 2) AS Response_Rate_Percentage
FROM customer_campaign_data
GROUP BY Marital_Status
ORDER BY Response_Rate_Percentage DESC;

-- Query 6: Total purchase counts across different channels
SELECT 
    SUM(NumWebPurchases) AS Total_Web_Purchases,
    SUM(NumCatalogPurchases) AS Total_Catalog_Purchases,
    SUM(NumStorePurchases) AS Total_Store_Purchases,
    SUM(NumWebVisitsMonth) AS Total_Web_Visits_Month
FROM customer_campaign_data;

-- ========================================================
-- Status: Step 3 (Database Design) & Step 4 (Data Ingestion 
-- and Sanity Checks) Completed Successfully.
-- ========================================================