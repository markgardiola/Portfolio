# Bike Sales Analysis & Customer Insights

**Tool:** Microsoft Excel  
**Project type:** Data cleaning, exploratory analysis, and interactive dashboard

## Project Overview

This project analyzes customer demographic and commuting information to explore how these characteristics relate to bike purchasing behavior. The goal is to turn a raw customer dataset into a structured analysis and an interactive Excel dashboard that makes purchasing patterns easier to explore.

The workbook contains four worksheets: `bike_buyers` (original data), `Working Sheet` (cleaned and transformed data), `Pivot Table` (analysis), and `Dashboard` (visual summary).

## Objectives

- Prepare the customer dataset for analysis.
- Compare bike purchase status across demographic and commuting groups.
- Explore the relationship between customer income and bike purchase status.
- Present key metrics and patterns in an interactive dashboard.

## Tools & Techniques

- Microsoft Excel
- Data cleaning and standardization
- Excel formulas and calculated columns
- Pivot Tables and Pivot Charts
- KPI reporting
- Slicers for interactive filtering

## Data Preparation

The original worksheet contains **1,026 customer records**. The working sheet contains **1,000 records** after the cleaning process.

Preparation included:
- Removing duplicate records.
- Standardizing marital-status and gender labels.
- Creating an `Age Bracket` calculated column to group customers into Adolescent, Middle Age, and Old segments.
- Keeping the original worksheet separate from the transformed working data.

## Analysis

The Pivot Tables examine:

1. **Average income by gender and bike purchase status**
2. **Bike purchase counts by commute distance**
3. **Bike purchase counts by age bracket**
4. **Overall purchase counts and purchase rate**

The dashboard brings the analysis together with KPI cards, three Pivot Charts, and slicers for Marital Status, Region, and Education.

## Selected Findings

Based on the workbook's Pivot Table results:

- **481 of 1,000 customers purchased a bike**, giving an overall purchase rate of **48.1%**.
- The Middle Age segment accounts for **388 purchasers out of 719 customers** in that segment (approximately **54.0%**).
- The 2–5 mile commute group has **95 purchasers out of 162 customers** (approximately **58.6%**).
- The More than 10 Miles commute group has **33 purchasers out of 111 customers** (approximately **29.7%**).
- Average income among bike purchasers is higher than among non-purchasers for both female and male customers in the workbook's income Pivot Table.

These are descriptive patterns in this dataset. They do not establish that age, commute distance, or income causes a customer to purchase a bike.

## Dashboard

Add a screenshot of the finished Excel dashboard to this repository, then replace the placeholder below:

![Bike Sales Dashboard](./images/bike-sales-dashboard.png)

## Files

- `Bike_Sales_Analysis_and_Customer_Insights.xlsx` — original data, cleaned working sheet, Pivot Tables, and dashboard.

## How to Use

1. Download the Excel workbook.
2. Open it in Microsoft Excel.
3. Navigate to the `Dashboard` worksheet to view the summary.
4. Use the available slicers to explore the dashboard by Marital Status, Region, and Education.
5. Review the `Working Sheet` and `Pivot Table` worksheets for the prepared data and supporting analysis.

## Limitations & Next Steps

- The dataset records customer purchase status; it does not provide transaction-level sales, revenue, or profit.
- The analysis identifies associations and descriptive patterns, not causal relationships.
- Future improvements could include a dedicated business recommendations worksheet and additional segment-level conversion-rate comparisons.

## Dataset Source

Add the original dataset name, source URL, and any applicable license or attribution requirements here before publishing.
