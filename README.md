# 🍕 Pizza Sales Analysis | SQL Project

## 📌 Project Overview
This project focuses on analyzing pizza sales data using **MySQL** to identify sales trends, customer ordering patterns, popular pizza categories, and revenue performance.

The objective is to extract meaningful business insights from raw sales data by writing SQL queries and performing data analysis.

## 🛠️ Tools & Technologies
- MySQL
- MySQL Workbench
- SQL

## 📂 Dataset Tables
The project uses four relational tables:

- `orders` – Order ID, date, and time.
- `order_details` – Order details, pizza ID, and quantity.
- `pizzas` – Pizza ID, size, and price.
- `pizza_types` – Pizza name, category, and ingredients.

## 🔍 Business Questions & SQL Analysis

### Basic Analysis

**Q1. Total Number of Orders**
- Retrieve the total number of orders placed.

**Q2. Total Revenue**
- Calculate the total revenue generated from pizza sales.

**Q3. Highest-Priced Pizza**
- Identify the highest-priced pizza.

**Q4. Most Common Pizza Size**
- Identify the most frequently ordered pizza size.

**Q5. Top 5 Most Ordered Pizza Types**
- Find the top 5 pizza types based on total quantities ordered.

### Intermediate Analysis

**Q6. Category-Wise Quantity**
- Calculate the total quantity ordered for each pizza category.

**Q7. Orders by Hour**
- Analyze the distribution of orders by hour of the day.

**Q8. Pizza Category Distribution**
- Find the number of pizza types available in each category.

**Q9. Average Daily Pizza Orders**
- Calculate the average number of pizzas ordered per day.

**Q10. Top 3 Pizzas by Revenue**
- Identify the top 3 pizza types generating the highest revenue.

### Advanced Analysis

**Q11. Revenue Contribution by Category**
- Calculate the percentage contribution of each pizza category to total revenue.

**Q12. Cumulative Revenue Analysis**
- Analyze cumulative revenue generated over time using SQL window functions.

**Q13. Top 3 Revenue-Generating Pizzas in Each Category**
- Identify the top 3 pizzas by revenue within each category using the RANK() window function.

## 💡 SQL Concepts Applied

- SELECT, WHERE, GROUP BY, ORDER BY
- Aggregate Functions: SUM(), COUNT(), AVG()
- Joins: INNER JOIN
- Subqueries
- Common Table Analysis
- Window Functions: RANK(), SUM() OVER()
- Date and Time Functions
- ROUND(), LIMIT
- Revenue and Percentage Calculations

## 📊 Key Learning Outcomes

- Developed practical SQL querying skills.
- Learned to work with multiple relational tables.
- Performed sales and revenue analysis.
- Identified popular pizza types and categories.
- Applied advanced SQL techniques for business analysis.
- Converted raw sales data into meaningful business insights.

## 📁 Project Structure

```text
Pizza-Sales-SQL-Analysis/
│
├── Dataset/
│   └── pizza_sales.csv
│
├── SQL/
│   └── Pizza_Sales_Queries.sql
│
├── Dashboard/
│   └── Pizza_Sales_Dashboard.png
│
└── README.md
```

## 👨‍💻 Author
**Aspiring Data Analyst**

Skills: SQL | MySQL | Data Analysis | Business Intelligence

---

⭐ If you find this project useful, feel free to explore the repository!
