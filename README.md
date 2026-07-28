# COVID-19 Data Exploration using SQL

## Project Overview

This project demonstrates SQL-based exploratory data analysis (EDA) on a global COVID-19 dataset. The objective is to extract meaningful insights by analysing infections, deaths, and vaccination trends using SQL Server.

The project showcases practical SQL techniques commonly used in data analysis, including data aggregation, joins, window functions, Common Table Expressions (CTEs), and views.

---

## Dataset

The analysis uses two datasets:

* **CovidDeaths** – Country-wise COVID-19 cases, deaths, population, and geographical information.
* **CovidVaccinations** – Daily vaccination statistics for each country.

---

## Objectives

* Explore COVID-19 cases and deaths across different countries.
* Calculate infection and death percentages.
* Compare infection rates with population.
* Identify countries and continents with the highest death counts.
* Analyse global COVID-19 trends over time.
* Track cumulative vaccination progress using window functions.

---

## SQL Concepts Demonstrated

### Data Retrieval

* SELECT statements
* Filtering using WHERE
* Sorting with ORDER BY
* Column aliasing

### Aggregate Functions

* SUM()
* MAX()
* GROUP BY

### Data Type Conversion

* CAST()

### Joins

* INNER JOIN between multiple tables
* Joining on multiple columns (Location and Date)

### Window Functions

* SUM() OVER()
* PARTITION BY
* Rolling cumulative calculations

### Common Table Expressions (CTEs)

* Creating reusable temporary result sets
* Simplifying complex analytical queries

### Views

* Creating reusable SQL views
* Storing transformed datasets for future analysis

---

## Key Analyses Performed

### 1. COVID-19 Cases vs Deaths

Calculated the percentage of deaths among confirmed cases to understand disease severity.

### 2. Country-Specific Analysis

Filtered data to analyse individual countries (e.g., India) and compare total cases with population.

### 3. Infection Rate by Population

Identified countries with the highest infection rates relative to their population.

### 4. Highest Death Counts

Determined countries and continents with the highest recorded COVID-19 deaths.

### 5. Global Daily Trends

Aggregated worldwide daily new cases and deaths to observe the progression of the pandemic.

### 6. Vaccination Progress

Joined deaths and vaccination datasets to analyse vaccination campaigns across countries.

### 7. Rolling Vaccination Count

Used SQL window functions to calculate cumulative vaccinations for each country over time.

### 8. Reusable Analytical View

Created a SQL View to simplify future reporting and dashboard development.

---

## Skills Demonstrated

* SQL Data Exploration
* Data Cleaning & Transformation
* Analytical Query Writing
* Relational Database Operations
* Window Functions
* CTEs
* Views
* Aggregate Analysis
* Business-Oriented Data Interpretation

---

## 🧰 Technologies Used

* Microsoft SQL Server
* SQL Server Management Studio (SSMS)

---

## 📚 Learning Outcomes

Through this project, I strengthened my understanding of:

* Writing efficient SQL queries for real-world datasets
* Performing exploratory data analysis using SQL
* Working with relational databases
* Using joins to combine datasets
* Applying window functions for cumulative calculations
* Building reusable SQL objects such as CTEs and Views
* Converting raw data into actionable insights

---

## Repository Structure

```
.
├── SQLQuery.sql          # Complete SQL analysis
└── README.md             # Project documentation
```

---

## Conclusion

This project demonstrates practical SQL skills used in data analytics, including querying, aggregating, joining tables, performing trend analysis, and creating reusable database objects. It reflects a workflow similar to what data analysts use to explore and derive insights from large real-world datasets.
