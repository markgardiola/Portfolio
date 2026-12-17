# World Layoffs: Data Cleaning & Exploratory Analysis

**Tool:** MySQL  
**Project type:** SQL data cleaning and exploratory data analysis

## Project Overview

This project uses a world layoffs dataset to examine workforce reductions across companies, industries, countries, and time periods. The SQL scripts focus on preparing the data for analysis and using aggregate queries and window functions to explore layoff patterns.

The project is organized into two scripts:

- `Data_Cleaning.sql`
- `Exploratory_Data_Analysis.sql`

## Objectives

- Identify and remove duplicate records.
- Standardize text fields and categorical values.
- Convert date values into a date data type.
- Review and handle missing values.
- Analyze layoffs by company, industry, country, and year.
- Calculate monthly rolling totals and rank companies by yearly layoffs.

## Tools & SQL Concepts

- MySQL
- `CREATE TABLE`, `INSERT`, `UPDATE`, `DELETE`, and `ALTER TABLE`
- `TRIM()` and `STR_TO_DATE()`
- `ROW_NUMBER()`
- Common Table Expressions (CTEs)
- `GROUP BY`, `HAVING`, and aggregate functions
- `DENSE_RANK()`
- Window aggregates using `SUM() OVER()`

## Workflow

### 1. Data Cleaning

The cleaning script:
- Creates staging tables based on the source table structure.
- Uses `ROW_NUMBER()` with a partition across the dataset fields to identify duplicate rows.
- Loads records with a row number into a second staging table and removes rows with a row number greater than one.
- Trims leading/trailing whitespace from company names.
- Standardizes crypto-related industry labels to `Crypto`.
- Removes trailing periods from country values.
- Converts text dates using `STR_TO_DATE()` and changes the column to the `DATE` data type.
- Reviews missing industry values and fills selected company industry values where the script has explicit mappings.
- Removes records where both `total_laid_off` and `percentage_laid_off` are missing.

**Implementation note:** The current script creates `layoffs_staging`, but the duplicate-detection query and the population of `layoffs_staging2` reference the original `layoffs` table. Before treating this as a reusable production workflow, update those references to use the intended staging source consistently and validate the resulting row counts.

### 2. Exploratory Data Analysis

The EDA script investigates:

- Maximum layoffs recorded for a company.
- Total layoffs by company.
- Total layoffs by industry.
- Total layoffs by country.
- Total layoffs by year.
- Monthly layoffs and cumulative rolling totals.
- Top five companies by layoffs for each year, using `DENSE_RANK()`.

## Key SQL Techniques Demonstrated

| Technique | Purpose |
|---|---|
| `ROW_NUMBER()` | Identify duplicate records |
| CTEs | Structure multi-step queries |
| `TRIM()` | Standardize text values |
| `STR_TO_DATE()` | Convert text dates into dates |
| `GROUP BY` and `SUM()` | Aggregate layoffs across categories |
| `DENSE_RANK()` | Rank companies within each year |
| `SUM() OVER()` | Calculate cumulative monthly layoffs |

## Files

- `Data_Cleaning.sql` — data preparation and cleaning queries.
- `Exploratory_Data_Analysis.sql` — aggregate analysis, rolling totals, and yearly company rankings.

## How to Run

1. Set up a MySQL database and import the source layoffs dataset.
2. Ensure the imported source table is named `layoffs` and has the columns referenced in the scripts.
3. Open the SQL files in MySQL Workbench or another MySQL-compatible SQL client.
4. Run `Data_Cleaning.sql` first.
5. Run `Exploratory_Data_Analysis.sql` after the cleaned table `layoffs_staging2` has been created.
6. Review query outputs and validate the cleaning results before interpreting the analysis.

The scripts use MySQL-specific syntax and may require changes for other database platforms.

## Validation & Future Improvements

- Compare source and cleaned row counts.
- Confirm that duplicate rows have been removed.
- Check remaining null and blank values by column.
- Validate date conversion and the minimum/maximum dates.
- Review manually assigned industry classifications against a documented source.
- Add percentage-based comparisons and further breakdowns where appropriate.

## Dataset Source

Add the original dataset name, source URL, and any applicable license or attribution requirements here before publishing.
