# SQL Portfolio: Advanced Practice Problems

> For more of my projects and analytics journey, visit my [Portfolio](https://pvenetis.github.io/).

This repository contains my solutions to a series of **advanced SQL practice problems** from [SQL Short Reads](https://sqlshortreads.com/sql-practice-problems/hard/).  
The project demonstrates my ability to work with complex queries, analytical functions, joins, aggregations, and window functions, with clear documentation and comments for readability.

---

## 📝 Problem Overview

The repository contains **12 challenging SQL problems**, covering topics such as:

- **Employee analysis:** Salary, tenure, and mentoring relationships  
- **Customer behavior:** Single-order customers, total spending, and order patterns  
- **Product and sales analytics:** Category performance, monthly trends, top suppliers  
- **Membership analytics:** Total spending, potential savings, and tier upgrades  
- **Email and domain analysis:** Extracting information from customer data  

Each SQL file includes:

- The full query solution
- Comments explaining logic and calculations
- Use of advanced SQL concepts (CTEs, window functions, ranking, LAG/LEAD, aggregates)

---

## ⚡ Key Skills Demonstrated

- Complex **joins** and **subqueries**  
- **Common Table Expressions (CTEs)** for modular query design  
- **Window functions**: `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, `LAG()`  
- Aggregations and conditional calculations  
- Data formatting and cleaning techniques  
- Sorting, filtering, and ranking datasets for analysis  
- Clear **documentation through comments** for readability and maintainability  

---

## 💡 Sample Insights

- Identified employees with salaries below job midpoint and calculated percent increase  
- Mapped mentors and mentees based on hire date per job  
- Evaluated whether salary strictly follows tenure within each job  
- Found customers who only placed a single order and analyzed order details  
- Determined top and bottom product categories for orders in 2007  
- Calculated the percentage of online orders over total orders per year  
- Ranked top 5 customers by total spending in 2008  
- Counted software products per supplier, excluding a discontinued supplier  
- Analyzed sales representative order counts across 2007–2008  
- Tracked monthly top product categories and consecutive performance in 2023  
- Extracted most common email domains among customers  
- Calculated potential savings for members upgrading tiers  

---

## ⚙️ Try it Yourself

You can test the queries yourself using [FreeSQL](https://freesql.com/), which hosts the necessary tables:

1. Open [https://freesql.com/](https://freesql.com/) in your browser  
2. Navigate to the database and make sure the tables (`oe.orders`, `oe.customers`, `oe.order_items`, `hr.employees`, etc.) are loaded  
3. Copy and paste each query from the repository into the editor  
4. Execute the queries and review the results  
5. Review comments in the SQL files to understand the logic and approach  

---

## 📌 Notes

- The queries are written for **Oracle SQL** syntax, but most can be adapted to other SQL dialects with minimal changes.  
- All queries are **commented** to demonstrate thought process and approach.  
- This repository is meant as a **portfolio showcase** for analytical SQL skills.  

---

## 🔗 References

- [SQL Short Reads – Hard SQL Practice Problems](https://sqlshortreads.com/sql-practice-problems/hard/)  
- [Oracle SQL Documentation](https://docs.oracle.com/en/database/oracle/oracle-database/)  

---

*© 2025 Peri Venetis – Advanced SQL Practice*
