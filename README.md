# Data-Driven Journey in Maji Ndogo | SQL Project

## Project Overview

This project uses SQL to explore a dataset related to water services in **Maji Ndogo**. The script works with employee, visit, water-source, water-quality, and well-pollution tables, demonstrating how SQL can turn operational records into structured summaries for analysis.

## Project Objectives

- Explore data across the core water-services tables.
- Calculate summary statistics and totals.
- Transform text, numeric, and date values.
- Group records to compare measures across categories.
- Filter and sort aggregated results for easier interpretation.

## SQL Skills Demonstrated

### Aggregate Functions
Examples using `COUNT()`, `MAX()`, `MIN()`, `AVG()`, and `SUM()` to count records and calculate summary measures.

### Text Functions
Examples using `UPPER()`, `LOWER()`, `CONCAT()`, `LEFT()`, and `REPLACE()` to transform and combine text values.

### Numeric Functions
Examples using `ROUND()`, `CEIL()`, `FLOOR()`, `ABS()`, and `MOD()` to perform numeric transformations and calculations.

### Date Functions
Examples using `YEAR()`, `CURRENT_DATE()`, `MONTH()`, `MONTHNAME()`, `DAY()`, and `DAYNAME()` to extract date components.

### Grouping, Filtering, and Sorting
Examples using:
- `GROUP BY` to summarize employees by province, visits by visit count, and pollution by test result.
- `HAVING` to filter grouped results using an aggregate condition.
- `ORDER BY` to rank grouped pollution totals in descending order.

## Tables Referenced

| Table | Fields and analysis represented in the script |
|---|---|
| `employee` | Employee names, positions, and provinces |
| `visits` | Visit counts, timestamps, and queue times |
| `water_source` | Water-source types and people served |
| `water_quality` | Subjective quality scores and visit counts |
| `well_pollution` | Pollutant measurements, test dates, and test results |

## Tools & Technologies

- **SQL** — data retrieval, transformation, aggregation, and grouping.
- **MySQL-compatible SQL syntax** — the script uses functions such as `YEAR()`, `MONTHNAME()`, `CEIL()`, and `CURRENT_DATE()`.

## Repository Structure

```text
Data-Driven-Journey-in-Maji-Ndogo/
├── README.md
└── Data-Driven journey in Maji Ndogo.sql
```

## How to Run

1. Set up the Maji Ndogo database in a SQL environment that supports the functions used in the script, such as MySQL.
2. Import the dataset and confirm that the referenced tables exist.
3. Open `Data-Driven journey in Maji Ndogo.sql` in your SQL editor.
4. Execute the statements section by section.
5. Review the result sets and adapt the queries to investigate further questions.

> **Note:** The uploaded SQL script contains implemented query examples as well as commented exercise prompts. Some prompts do not yet have a completed query beneath them. Review each statement against your database schema before execution.

## What This Project Demonstrates

This project showcases practical SQL skills relevant to data analysis, including querying relational data, applying built-in functions, summarizing records, comparing grouped results, and preparing outputs for interpretation.

## Author

**Tech Sophia**  
*Aspiring Data Analyst | SQL*

- GitHub: [Add your GitHub profile](https://github.com/)
- LinkedIn: [Add your LinkedIn profile](https://www.linkedin.com/in/oguji-sophia-b79ab71a6/)

---

*Thank you for reviewing my project. Feedback and opportunities to grow as a data analyst are welcome.*
