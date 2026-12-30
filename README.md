# Pizza Sales Analysis | MySQL, SQL, Excel & Power BI

## Project Overview
This project analyzes one year of pizza sales transactions to explore order activity, product pricing, category performance, and revenue contribution. SQL queries were written and executed in MySQL. Microsoft Excel was used to store/manage the dataset, and Power BI was used to create the relational data model and table relationships. The project presentation contains query screenshots and their result grids.

## Business Objective
The objective is to use relational sales data to answer business questions about total orders, revenue, pizza pricing and sizes, category-level demand, hourly order patterns, daily sales volume, and revenue contribution.

## Dataset
The dataset contains four CSV files covering **January 1, 2015 to December 31, 2015**.

| CSV file | Table used in MySQL | Description |
|---|---|---|
| `orders.csv` | `orderss` | Order ID, date, and time |
| `order_details.csv` | `order_details_converted` | Order-detail ID, order ID, pizza ID, and quantity |
| `pizzas.csv` | `pizza` | Pizza ID, pizza type ID, size, and price |
| `pizza_types.csv` | `pizza_type` | Pizza type ID, name, category, and ingredients |

### Dataset snapshot
- Orders: **21,350**
- Order-detail records: **48,620**
- Pizza variants: **96**
- Pizza types: **32**
- Total quantity recorded: **49,574 pizzas**
- Calculated revenue: **817,860.05** (currency unit not specified in the source dataset)

## Tools & Technologies
- **MySQL / SQL:** querying, joins, grouping, aggregate functions, sorting, subqueries, and revenue calculations.
- **Microsoft Excel:** storing and managing the dataset.
- **Microsoft Power BI:** creating the data model and defining relationships between the four tables.

## Data Model & Relationships
The Power BI model connects the four tables using these keys:
1. `orderss[order_id]` → `order_details_converted[order_id]`
2. `pizza[pizza_id]` → `order_details_converted[pizza_id]`
3. `pizza_type[pizza_type_id]` → `pizza[pizza_type_id]`

## SQL Analysis
The SQL script in [`SQL Queries/Pizza_Sales_Analysis.sql`](SQL%20Queries/Pizza_Sales_Analysis.sql) includes queries to:
1. Count total orders.
2. Calculate total revenue.
3. Find the highest-priced pizza.
4. Find the most frequent pizza size by order-detail record count.
5. Calculate quantity sold by pizza category.
6. Analyze order distribution by hour.
7. Count pizza types in each category.
8. Calculate average pizzas ordered per active day.
9. Find the top three pizza types by revenue.
10. Calculate each category's percentage contribution to total revenue.

## Selected Findings
- Total orders: **21,350**.
- Total revenue: **817,860.05**.
- Highest-priced pizza: **The Greek Pizza** at **35.95**.
- Most frequent size by order-detail record count: **Large (L)** with **18,526** records.
- Classic category quantity: **14,888**; Supreme: **11,987**; Veggie: **11,649**; Chicken: **11,050**.
- Top three pizza types by revenue: **The Thai Chicken Pizza (43,434.25)**, **The Barbecue Chicken Pizza (42,768.00)**, and **The California Chicken Pizza (41,409.50)**.
- Revenue contribution by category: **Classic 26.91%**, **Supreme 25.46%**, **Chicken 23.96%**, and **Veggie 23.68%**. Percentages may total 100.01% due to rounding.

## Project Presentation
See [`Presentation/Pizza_Sales_Analysis.pdf`](Presentation/Pizza_Sales_Analysis.pdf) for the 14-page presentation containing the introduction, business questions, Power BI data model screenshot, SQL query screenshots, and query results.

## How to Use
1. Download the four CSV files from the `Dataset` folder.
2. Import them into MySQL and use the table names shown in the Dataset table above (or update the SQL script to match your chosen table names).
3. Open and run the queries in `SQL Queries/Pizza_Sales_Analysis.sql`.
4. Review the PDF presentation for the data model and result screenshots.

## Learning Outcomes
- Practiced SQL joins across multiple related tables.
- Used aggregate functions, `GROUP BY`, `ORDER BY`, and subqueries.
- Calculated revenue and category contribution.
- Understood relational data modelling and table relationships in Power BI.

## Author
**Pooja Foujdar**
