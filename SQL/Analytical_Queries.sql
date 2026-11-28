/*
===============================================================================
Real Estate Market & Valuation Analytics — Analytical SQL Queries (SQL Server)
Author: Mohamed Fouad
Database: Real_Estate
Source Table: [dbo].[R_Estatee] (9,480 cleaned residential sales, 2000–2022)
===============================================================================
*/

-- Create / select database
-- CREATE DATABASE Real_Estate;
USE Real_Estate;
GO

-------------------------------------------------------------------------------
-- 1. MARKET OVERVIEW & EXECUTIVE SCORECARD
-------------------------------------------------------------------------------
SELECT
    COUNT(*)                                        AS Houses_Sold,
    SUM([Price])                                    AS Total_Sales,
    ROUND(AVG([Price]), 2)                          AS Avg_Price,
    ROUND(AVG([House_Size_s_feet]), 2)              AS Avg_House_Size_SqFt,
    ROUND(SUM([Price]) * 1.0
          / NULLIF(SUM([House_Size_s_feet]), 0), 2) AS Avg_Price_Per_SqFt
FROM [dbo].[R_Estatee]
WHERE [Year] >= 2000;
GO

-------------------------------------------------------------------------------
-- 2. CAPITAL CONCENTRATION BY PROPERTY SIZE TIER (WITH MARKET SHARE)
-------------------------------------------------------------------------------
SELECT
    [Size_Status],
    COUNT(*)                                        AS Houses_Sold,
    SUM([Price])                                    AS Total_Sales,
    ROUND(SUM([Price]) * 100.0
          / SUM(SUM([Price])) OVER (), 2)           AS Sales_Share_Pct,
    ROUND(AVG([Price]), 2)                          AS Avg_Price,
    ROUND(AVG([House_Size_s_feet]), 2)              AS Avg_Size_SqFt,
    ROUND(SUM([Price]) * 1.0
          / NULLIF(SUM([House_Size_s_feet]), 0), 2) AS Price_Per_SqFt
FROM [dbo].[R_Estatee]
WHERE [Year] >= 2000
GROUP BY [Size_Status]
ORDER BY Total_Sales DESC;
GO

-------------------------------------------------------------------------------
-- 3. BEDROOM PRICING ELASTICITY & MARGINAL VALUATION
-------------------------------------------------------------------------------
WITH Bedroom_Stats AS (
    SELECT
        [No_Bedrooms],
        COUNT(*)                                    AS Houses_Sold,
        ROUND(AVG([Price]), 2)                      AS Avg_Price,
        SUM([Price])                                AS Total_Sales
    FROM [dbo].[R_Estatee]
    WHERE [Year] >= 2000
    GROUP BY [No_Bedrooms]
)
SELECT
    [No_Bedrooms],
    Houses_Sold,
    Avg_Price,
    Total_Sales,
    LAG(Avg_Price) OVER (ORDER BY [No_Bedrooms])    AS Prev_Tier_Avg_Price,
    ROUND(
        (Avg_Price - LAG(Avg_Price) OVER (ORDER BY [No_Bedrooms])) * 100.0
        / NULLIF(LAG(Avg_Price) OVER (ORDER BY [No_Bedrooms]), 0), 2
    )                                               AS Marginal_Price_Change_Pct
FROM Bedroom_Stats
ORDER BY [No_Bedrooms];
GO

-------------------------------------------------------------------------------
-- 4. YEAR-OVER-YEAR SALES VOLUME, REVENUE & SIZE TREND (2000–2022)
-------------------------------------------------------------------------------
WITH Yearly_Summary AS (
    SELECT
        [Year],
        COUNT(*)                                    AS Houses_Sold,
        SUM([Price])                                AS Yearly_Sales,
        ROUND(AVG([Price]), 2)                      AS Avg_Price,
        ROUND(AVG([House_Size_s_feet]), 2)          AS Avg_House_Size
    FROM [dbo].[R_Estatee]
    WHERE [Year] >= 2000
    GROUP BY [Year]
)
SELECT
    [Year],
    Houses_Sold,
    Yearly_Sales,
    Avg_Price,
    Avg_House_Size,
    ROUND(
        (Yearly_Sales - LAG(Yearly_Sales) OVER (ORDER BY [Year])) * 100.0
        / NULLIF(LAG(Yearly_Sales) OVER (ORDER BY [Year]), 0), 2
    )                                               AS YoY_Sales_Growth_Pct,
    ROUND(AVG(Yearly_Sales) OVER (
        ORDER BY [Year]
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2)                                           AS Rolling_3Yr_Avg_Sales
FROM Yearly_Summary
ORDER BY [Year];
GO

-------------------------------------------------------------------------------
-- 5. STATE SALES CONCENTRATION WITH CUMULATIVE SHARE (PARETO CHECK)
-------------------------------------------------------------------------------
WITH State_Sales AS (
    SELECT
        [State],
        COUNT(*)                                    AS Total_Houses,
        SUM([Price])                                AS Total_Sales,
        ROUND(AVG([Price]), 2)                      AS Avg_Price,
        ROUND(AVG([House_Size_s_feet]), 2)          AS Avg_House_Size
    FROM [dbo].[R_Estatee]
    WHERE [Year] >= 2000
    GROUP BY [State]
)
SELECT
    [State],
    Total_Houses,
    Total_Sales,
    Avg_Price,
    Avg_House_Size,
    ROUND(Total_Sales * 100.0 / SUM(Total_Sales) OVER (), 2)          AS Market_Share_Pct,
    ROUND(SUM(Total_Sales) OVER (ORDER BY Total_Sales DESC
          ROWS UNBOUNDED PRECEDING) * 100.0
          / SUM(Total_Sales) OVER (), 2)                              AS Cumulative_Share_Pct,
    RANK() OVER (ORDER BY Total_Sales DESC)                           AS State_Rank
FROM State_Sales
ORDER BY Total_Sales DESC;
GO

-------------------------------------------------------------------------------
-- 6. TOP CITIES BY SALES VOLUME & RANK WITHIN STATE
-------------------------------------------------------------------------------
WITH City_Sales AS (
    SELECT
        [State],
        [City],
        COUNT(*)                                    AS Houses_Sold,
        SUM([Price])                                AS Total_Sales,
        ROUND(AVG([Price]), 2)                      AS Avg_Price
    FROM [dbo].[R_Estatee]
    WHERE [Year] >= 2000
    GROUP BY [State], [City]
)
SELECT TOP (20)
    [City],
    [State],
    Houses_Sold,
    Total_Sales,
    Avg_Price,
    ROUND(Total_Sales * 100.0 / SUM(Total_Sales) OVER (), 2)          AS Share_Pct,
    ROW_NUMBER() OVER (PARTITION BY [State] ORDER BY Total_Sales DESC) AS Rank_In_State
FROM City_Sales
ORDER BY Total_Sales DESC;
GO

-------------------------------------------------------------------------------
-- 7. PROPERTY PRICE RANGE DISTRIBUTION
-------------------------------------------------------------------------------
WITH PriceRanges AS (
    SELECT
        CASE
            WHEN [Price] < 1000000                  THEN 'Under $1M'
            WHEN [Price] BETWEEN 1000000  AND 4999999  THEN '$1M - $5M'
            WHEN [Price] BETWEEN 5000000  AND 9999999  THEN '$5M - $10M'
            WHEN [Price] BETWEEN 10000000 AND 14999999 THEN '$10M - $15M'
            ELSE '$15M and Above'
        END AS Price_Range,
        [Price]
    FROM [dbo].[R_Estatee]
    WHERE [Year] >= 2000
)
SELECT
    Price_Range,
    COUNT(*)                                        AS Number_Of_Houses,
    SUM([Price])                                    AS Total_Sales,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS Unit_Share_Pct
FROM PriceRanges
GROUP BY Price_Range
ORDER BY Number_Of_Houses DESC;
GO

-------------------------------------------------------------------------------
-- 8. TOP 10 MOST EXPENSIVE PROPERTIES
-------------------------------------------------------------------------------
SELECT TOP (10)
    [Zip_Code],
    [City],
    [State],
    [No_Beds],
    [No_Baths],
    [No_Bedrooms],
    [House_Size_s_feet],
    [Size_Status],
    [Sold_Date],
    [Price]
FROM [dbo].[R_Estatee]
WHERE [Year] >= 2000
ORDER BY [Price] DESC;
GO

-------------------------------------------------------------------------------
-- 9. ZIP-CODE VALUATION BENCHMARKING
-------------------------------------------------------------------------------
SELECT
    [Zip_Code],
    [City],
    [State],
    COUNT(*)                                        AS Houses_Sold,
    ROUND(AVG([Price]), 2)                          AS Avg_Price,
    ROUND(AVG([Price]) - (SELECT AVG([Price]) FROM [dbo].[R_Estatee] WHERE [Year] >= 2000), 2)
                                                    AS Variance_Vs_Market_Avg
FROM [dbo].[R_Estatee]
WHERE [Year] >= 2000
GROUP BY [Zip_Code], [City], [State]
HAVING COUNT(*) >= 10
ORDER BY Avg_Price DESC;
GO
