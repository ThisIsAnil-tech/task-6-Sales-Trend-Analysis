# 📊 TASK 6: Sales Trend Analysis Using Aggregations

**Author:** ANIL A  
**Task Name:** Sales Trend Analysis Using Aggregations  
**Tools Used:** SQL (SQLite)  
**Environment:** VS Code (Windows)  

---

## 📌 Objective
To analyze **monthly revenue** and **order volume** from an online sales dataset using SQL aggregation functions in order to understand **time-based sales trends**.

---

## 🧾 Dataset Description
**Table Name:** `online_sales`

| Column Name | Description |
|------------|-------------|
| order_id | Unique order identifier |
| order_date | Date of order |
| amount | Order amount (revenue) |
| product_id | Product identifier |

---

## 🛠️ Tools & Technologies
- **SQLite** – Database
- **VS Code** – Code editor
- **PowerShell Terminal** – Query execution

---

## 🧠 Concepts Used
- `GROUP BY` (year & month)
- `SUM()` for revenue calculation
- `COUNT(DISTINCT order_id)` for order volume
- Date extraction using `strftime()`
- Sorting using `ORDER BY`
- Filtering by time period

---

## ▶️ How to Run the Project (Step-by-Step)

### 1️⃣ Open Project in VS Code
- Open VS Code
- File → Open Folder → `task-6-Sales-Trend-Analysis`

---

### 2️⃣ Open Terminal
- Terminal → New Terminal

---

### 3️⃣ Navigate to Database Folder
```powershell
cd database
