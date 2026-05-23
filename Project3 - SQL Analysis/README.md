# 🗄️ SQL Data Analysis — DecodeLabs Internship Project 3

![SQL](https://img.shields.io/badge/SQL-Microsoft%20SQL%20Server-blue)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)
![Internship](https://img.shields.io/badge/DecodeLabs-Batch%202026-orange)

---

## 📌 Project Title
**SQL Data Analysis on E-Commerce Orders Dataset**

---

## 📖 Description

This project is the **third milestone** of the DecodeLabs Data Analytics Internship (Batch 2026).

The goal is to use **SQL queries** to extract actionable business insights from a real-world e-commerce dataset containing **1,200 orders**. The analysis covers filtering, grouping, sorting, and aggregating data to answer key business questions.

This project builds directly on:
- **Project 1** — Data Cleaning & Preparation
- **Project 2** — Exploratory Data Analysis (EDA)

---

## 📊 Dataset

| Property | Details |
|----------|---------|
| Source | DecodeLabs E-Commerce Orders Dataset |
| Total Records | 1,200 rows |
| Columns | OrderID, Date, CustomerID, Product, Quantity, UnitPrice, PaymentMethod, OrderStatus, TotalPrice, ReferralSource, CouponCode, Month |
| Tool | Microsoft SQL Server (SSMS) |

---

## 🎯 Key Requirements Covered

| Requirement | Status |
|-------------|--------|
| ✅ SELECT queries | Done |
| ✅ WHERE clause (filtering) | Done |
| ✅ ORDER BY (sorting) | Done |
| ✅ GROUP BY (grouping) | Done |
| ✅ COUNT() aggregation | Done |
| ✅ SUM() aggregation | Done |
| ✅ AVG() aggregation | Done |
| ✅ HAVING clause | Done |

---

## 💡 Business Questions Answered

1. 📦 **Which product has the most orders?**
2. 💰 **Which product generates the highest revenue?**
3. 🏦 **Which payment method has the highest average order value?**
4. 📣 **Which referral source brings the most customers?**
5. 📅 **What is the monthly revenue trend?**
6. 🎟️ **Which coupon codes are used the most?**
7. 📬 **What is the breakdown of order statuses?**

---

## 🚀 How to Run

### Prerequisites
- Microsoft SQL Server installed
- SQL Server Management Studio (SSMS)
- The dataset imported as a table named `project`

### Steps

**1. Clone this repository:**
```bash
git clone https://github.com/YOUR_USERNAME/sql-data-analysis-decodelabs.git
```

**2. Open SSMS and connect to your server**

**3. Open the SQL file:**
```
File → Open → File → DecodeLabs_Project3_SQL.sql
```

**4. Make sure you are using the correct database:**
```sql
USE DecodeLabs_Project3;
```

**5. Run any query by selecting it and pressing:**
```
F5  or  Click Execute ▶️
```

---

## 📁 Project Structure

```
sql-data-analysis-decodelabs/
│
├── DecodeLabs_Project3_SQL.sql   ← All SQL queries
├── README.md                     ← You are here
```

---

## 🔍 Sample Queries

**Top 5 Products by Revenue:**
```sql
SELECT TOP 5 Product,
       COUNT(*) AS Total_Orders,
       SUM(TotalPrice) AS Total_Revenue
FROM project
GROUP BY Product
ORDER BY Total_Revenue DESC;
```

**Average Order Value by Payment Method:**
```sql
SELECT PaymentMethod,
       AVG(TotalPrice) AS Avg_Order_Value
FROM project
GROUP BY PaymentMethod
ORDER BY Avg_Order_Value DESC;
```

---

## 🧠 Key Concepts Learned

- **Declarative SQL thinking** — defining *what* you want, not *how* to get it
- **SQL Execution Order** — FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY
- **The Alias Trap** — why you can't use SELECT aliases inside WHERE
- **HAVING vs WHERE** — filtering before vs after grouping
- **NULL handling** — COUNT(*) includes NULLs, SUM/AVG ignore them

---

## 👨‍💻 Author

**Internship:** DecodeLabs Data Analytics — Batch 2026
**Track:** Data Analytics
**Project:** 3 of 3 ✅

---

## 📬 Contact DecodeLabs

- 🌐 [www.decodelabs.tech](http://www.decodelabs.tech)
- 📧 decodelabs.tech@gmail.com
- 📍 Greater Lucknow, India
