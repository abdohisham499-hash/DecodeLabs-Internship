-- ============================================================
-- DecodeLabs Internship | Batch 2026
-- Project 3: SQL Data Analysis
-- Intern: Data Analytics Track
-- ============================================================

USE DecodeLabs_Project3;
GO

-- ============================================================
-- STEP 1: VERIFY DATA
-- ============================================================

-- Check total rows imported
SELECT COUNT(*) AS TotalRows 
FROM project;

-- Preview the dataset
SELECT TOP 10 *
FROM project;

-- ============================================================
-- STEP 2: BASIC SELECT QUERIES
-- ============================================================

-- 2.1 View all data
SELECT * 
FROM project;

-- 2.2 Select specific columns only
SELECT OrderID, Product, TotalPrice
FROM project;

-- 2.3 View top 10 rows
SELECT TOP 10 *
FROM project;

-- ============================================================
-- STEP 3: WHERE CLAUSE (FILTERING)
-- ============================================================

-- 3.1 Show only Delivered orders
SELECT OrderID, Product, OrderStatus, TotalPrice
FROM project
WHERE OrderStatus = 'Delivered';

-- 3.2 Show orders where TotalPrice is more than 2000
SELECT OrderID, Product, TotalPrice
FROM project
WHERE TotalPrice > 2000;

-- 3.3 Show only Laptop orders
SELECT OrderID, Product, Quantity, TotalPrice
FROM project
WHERE Product = 'Laptop';

-- 3.4 Combine two conditions with AND
SELECT OrderID, Product, OrderStatus, TotalPrice
FROM project
WHERE Product = 'Laptop' 
AND OrderStatus = 'Delivered';

-- ============================================================
-- STEP 4: ORDER BY (SORTING)
-- ============================================================

-- 4.1 Sort orders from most expensive to cheapest
SELECT OrderID, Product, TotalPrice
FROM project
ORDER BY TotalPrice DESC;

-- 4.2 Sort orders from cheapest to most expensive
SELECT OrderID, Product, TotalPrice
FROM project
ORDER BY TotalPrice ASC;

-- 4.3 Sort products alphabetically
SELECT OrderID, Product, OrderStatus
FROM project
ORDER BY Product ASC;

-- 4.4 Combine WHERE and ORDER BY
SELECT OrderID, Product, TotalPrice, OrderStatus
FROM project
WHERE OrderStatus = 'Delivered'
ORDER BY TotalPrice DESC;

-- ============================================================
-- STEP 5: GROUP BY + AGGREGATIONS (COUNT, SUM, AVG)
-- ============================================================

-- 5.1 COUNT: How many orders per Product?
SELECT Product, COUNT(*) AS Total_Orders
FROM project
GROUP BY Product
ORDER BY Total_Orders DESC;

-- 5.2 SUM: Total revenue per Product
SELECT Product, SUM(TotalPrice) AS Total_Revenue
FROM project
GROUP BY Product
ORDER BY Total_Revenue DESC;

-- 5.3 AVG: Average order value per Payment Method
SELECT PaymentMethod, AVG(TotalPrice) AS Avg_Order_Value
FROM project
GROUP BY PaymentMethod
ORDER BY Avg_Order_Value DESC;

-- 5.4 Combine COUNT, SUM and AVG together
SELECT Product, 
       COUNT(*) AS Total_Orders,
       SUM(TotalPrice) AS Total_Revenue,
       AVG(TotalPrice) AS Avg_Order_Value
FROM project
GROUP BY Product
ORDER BY Total_Revenue DESC;

-- ============================================================
-- STEP 6: HAVING (FILTER AFTER GROUPING)
-- ============================================================

-- 6.1 Show only products with more than 100 orders
SELECT Product, COUNT(*) AS Total_Orders
FROM project
GROUP BY Product
HAVING COUNT(*) > 100;

-- 6.2 Show only products with total revenue above 50,000
SELECT Product, SUM(TotalPrice) AS Total_Revenue
FROM project
GROUP BY Product
HAVING SUM(TotalPrice) > 50000
ORDER BY Total_Revenue DESC;

-- 6.3 Show payment methods with average order value above 500
SELECT PaymentMethod, AVG(TotalPrice) AS Avg_Order_Value
FROM project
GROUP BY PaymentMethod
HAVING AVG(TotalPrice) > 500
ORDER BY Avg_Order_Value DESC;

-- 6.4 Show order statuses with more than 200 orders
SELECT OrderStatus, COUNT(*) AS Total_Orders
FROM project
GROUP BY OrderStatus
HAVING COUNT(*) > 200
ORDER BY Total_Orders DESC;

-- ============================================================
-- STEP 7: BUSINESS INSIGHT QUERIES (FINAL)
-- ============================================================

-- 7.1 Top 5 products by revenue
SELECT TOP 5 Product, 
       COUNT(*) AS Total_Orders,
       SUM(TotalPrice) AS Total_Revenue
FROM project
GROUP BY Product
ORDER BY Total_Revenue DESC;

-- 7.2 Best referral source by number of orders
SELECT ReferralSource, 
       COUNT(*) AS Total_Orders,
       SUM(TotalPrice) AS Total_Revenue
FROM project
GROUP BY ReferralSource
ORDER BY Total_Orders DESC;

-- 7.3 Monthly revenue trend
SELECT Month, 
       COUNT(*) AS Total_Orders,
       SUM(TotalPrice) AS Total_Revenue
FROM project
GROUP BY Month
ORDER BY Month ASC;

-- 7.4 Most used coupon codes
SELECT CouponCode, 
       COUNT(*) AS Times_Used,
       SUM(TotalPrice) AS Total_Revenue
FROM project
GROUP BY CouponCode
ORDER BY Times_Used DESC;

-- 7.5 Order status breakdown
SELECT OrderStatus,
       COUNT(*) AS Total_Orders,
       ROUND(AVG(TotalPrice), 2) AS Avg_Order_Value,
       SUM(TotalPrice) AS Total_Revenue
FROM project
GROUP BY OrderStatus
ORDER BY Total_Orders DESC;

-- ============================================================
-- END OF PROJECT 3 | DecodeLabs Internship Batch 2026
-- ============================================================
