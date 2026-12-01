# Retail Sales Data Analysis Using PostgreSQL

A beginner-friendly SQL project that cleans a retail transactions dataset and answers ten business questions about sales, customers and purchasing patterns, using **PostgreSQL**.

## Table of Contents

- [Business Problem](#business-problem)
- [Objectives](#objectives)
- [Dataset](#dataset)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Data Cleaning](#data-cleaning)
- [Business Questions](#business-questions)
- [SQL Concepts Used](#sql-concepts-used)
- [Key Insights](#key-insights)
- [Author](#author)

## Business Problem

A retail business wants to understand its sales performance, customer behavior and product category trends to find opportunities for growth. This project uses SQL to identify high-performing categories, valuable customers, monthly sales trends and purchasing patterns, so the business can make data-driven decisions.

## Objectives

1. Create and load a `retail_sales` table.
2. Clean the data by handling NULL values and standardizing gender values.
3. Answer business questions with SQL queries.
4. Summarize findings that support business decisions.

## Dataset

The analysis uses a single table, `retail_sales`, with one row per transaction.

| Column | Type | Description |
|---|---|---|
| `transaction_id` | INT (PK) | Unique identifier for each transaction |
| `sale_date` | DATE | Date of the transaction |
| `sale_time` | TIME | Time of the transaction |
| `customer_id` | INT | Unique identifier for each customer |
| `gender` | VARCHAR(15) | Gender of the customer |
| `age` | INT | Age of the customer |
| `category` | VARCHAR(15) | Product category purchased |
| `price_per_unit` | FLOAT | Price of a single unit |
| `quantity` | INT | Number of units purchased |
| `cogs` | FLOAT | Cost of goods sold |
| `total_sale` | FLOAT | Total sales amount of the transaction |

## Project Structure

```
SQL-Retail-Sales-Analysis/
├── Retail_Data_Analysis_Practice_Project_Using_PostgreSQL.sql   # Table creation, cleaning and analysis queries
├── Retail-Sales-Analysis-Project.pptx                           # Project presentation
├── retail_sales.csv                                             # Dataset (add your CSV here)
└── README.md
```

## Getting Started

**Prerequisites:** PostgreSQL and a client such as pgAdmin or `psql`.

1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/SQL-Retail-Sales-Analysis.git
   cd SQL-Retail-Sales-Analysis
   ```
2. Create a database named `Retail` (or any name you prefer).
3. Run the `CREATE TABLE` statement from the SQL file.
4. Import your CSV into the `retail_sales` table (in pgAdmin: right-click the table, then **Import/Export Data**).
5. Run the rest of the SQL script section by section.

## Data Cleaning

- Check every column for NULL values.
- Delete records containing NULLs.
- Replace `M` with `Male` and `F` with `Female` in the `gender` column.
- Re-query the table to verify the cleaned data.

```sql
DELETE FROM retail_sales
WHERE transaction_id IS NULL OR sale_date IS NULL OR sale_time IS NULL
   OR customer_id IS NULL OR gender IS NULL OR age IS NULL
   OR category IS NULL OR quantity IS NULL OR price_per_unit IS NULL
   OR cogs IS NULL OR total_sale IS NULL;

UPDATE retail_sales SET gender = 'Female' WHERE gender = 'F';
UPDATE retail_sales SET gender = 'Male'   WHERE gender = 'M';
```

## Business Questions

| # | Question |
|---|---|
| 1 | Retrieve all sales made on 5 November 2022. |
| 2 | Retrieve Clothing transactions with quantity above 2 in November 2022. |
| 3 | Calculate total sales revenue and number of transactions per category. |
| 4 | Find the average age of customers who bought Beauty products. |
| 5 | Retrieve transactions where total sales were 1000 or more. |
| 6 | Count transactions by gender in each category. |
| 7 | Calculate monthly sales for each year and find the best-selling month per year. |
| 8 | Find the top 5 customers by total sales. |
| 9 | Count unique customers per category. |
| 10 | Group orders into Morning, Afternoon and Evening shifts and count each. |

### Example: best-selling month in each year

```sql
WITH monthly_sales AS (
    SELECT
        EXTRACT(YEAR FROM sale_date)  AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        SUM(total_sale) AS total_sales,
        RANK() OVER (
            PARTITION BY EXTRACT(YEAR FROM sale_date)
            ORDER BY SUM(total_sale) DESC
        ) AS rnk
    FROM retail_sales
    GROUP BY 1, 2
)
SELECT * FROM monthly_sales WHERE rnk = 1;
```

### Example: sales by time shift

```sql
SELECT
    CASE
        WHEN sale_time < '12:00:00' THEN 'Morning'
        WHEN sale_time < '18:00:00' THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY shift
ORDER BY total_orders DESC;
```

## SQL Concepts Used

- `CREATE TABLE`, primary keys and data types
- `DELETE` and `UPDATE` for data cleaning
- `WHERE`, `ORDER BY`, `LIMIT`
- Aggregates: `SUM`, `COUNT`, `AVG`, `ROUND`, `COUNT(DISTINCT ...)`
- `GROUP BY`
- CTEs (`WITH`) and window functions (`RANK() OVER`)
- `EXTRACT` for date parts and `CASE` for conditional grouping

## Key Insights

> Add your own results here after running the queries, for example:

- **Top category by revenue:** _fill in_
- **Average age of Beauty customers:** _fill in_
- **Best-selling month per year:** _fill in_
- **Top 5 customers:** _fill in_
- **Busiest shift:** _fill in_

## Author

**Akshay Besekar**
[LinkedIn](https://www.linkedin.com/) | [GitHub](https://github.com/)

If you found this project useful, feel free to star the repository.
