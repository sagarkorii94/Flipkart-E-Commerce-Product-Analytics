# Flipkart E-Commerce Product Analytics | SQL, Python & Power BI

## Project Overview

This project focuses on analysing Flipkart's e-commerce product catalogue to identify insights related to product categories, brand distribution, pricing patterns, discounts, and customer product ratings.

Using Python for data cleaning, SQL for data analysis, and Power BI for interactive visualisation, this project demonstrates an end-to-end data analytics workflow.

**Project Objective:** Transform raw e-commerce product data into meaningful business insights through data preparation, SQL queries, DAX calculations, and interactive dashboards.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas & NumPy | Data manipulation and validation |
| SQL Server | Data querying and business analysis |
| Power BI Desktop | Interactive dashboard development |
| DAX | Measures and calculated columns |
| Power Query | Data transformation |

## Dataset Information

- **Dataset:** Flipkart E-commerce Product Dataset
- **Original Records:** 20,000
- **Data Type:** Product catalogue information
- **Format:** CSV

### Key Dataset Columns

- `uniq_id` – Unique product identifier
- `product_name` – Product name
- `product_category_tree` – Product category hierarchy
- `retail_price` – Original product price
- `discounted_price` – Discounted product price
- `brand` – Product brand
- `product_rating` – Product rating
- `overall_rating` – Overall rating information
- `crawl_timestamp` – Data collection timestamp

## Project Workflow

### 1. Data Cleaning & Preparation – Python

- Imported the raw CSV dataset using Pandas.
- Checked missing values and duplicate records.
- Standardised text formatting and column values.
- Handled missing brand information.
- Validated numerical columns and pricing information.
- Prepared the cleaned dataset for SQL analysis.

### 2. SQL Business Analysis

Used SQL Server to perform product-level analysis using:

- Aggregate functions
- GROUP BY and ORDER BY
- Joins and subqueries
- Common Table Expressions (CTEs)
- Window functions
- Conditional logic

**Business questions explored:**

- Which product categories contain the most products?
- Which brands have the largest product catalogue?
- What are the average retail and discounted prices?
- Which products offer the highest discounts?
- How are product ratings distributed?
- How does pricing vary across product categories?

### 3. Power BI Dashboard Development

Developed an interactive three-page dashboard.

**Page 1 – E-Commerce Overview**
- Total Products
- Total Brands
- Average Retail Price
- Average Discounted Price
- Average Discount Percentage
- Average Product Rating

**Page 2 – Category & Brand Analysis**
- Product distribution by category
- Top 10 brands by product count
- Average pricing by category
- Brand availability analysis
- Category-wise product distribution

**Page 3 – Pricing & Rating Analysis**
- Discount distribution
- Retail vs discounted price comparison
- Product rating distribution
- Product price vs rating analysis
- Products with the highest discount amounts

### 4. DAX & Interactive Features

Created DAX measures and calculated columns for:

- Total product count
- Brand count
- Average pricing
- Average discount percentage
- Average discount amount
- Product rating calculations
- Brand coverage percentage
- Discount classification

Added interactive slicers and page navigation to support dynamic analysis.

## Key Insights

The project enables analysis of:

- Product concentration across categories and brands.
- Differences between retail and discounted prices.
- Distribution of product discounts.
- Availability of brand information.
- Product rating patterns.
- Product catalogue characteristics.

*Actual findings and numerical insights can be added after validating the completed dashboard.*

## Dashboard Preview

### Page 1 – E-Commerce Overview

![img alt][PowerBi/Overview.png](https://github.com/sagarkorii94/Flipkart-E-Commerce-Product-Analytics/blob/main/PowerBi/Overview.png)

### Page 2 – Category & Brand Analysis

[![Category and Brand Dashboard](Screenshots/category-brand.png)](https://github.com/sagarkorii94/Flipkart-E-Commerce-Product-Analytics/blob/main/PowerBi/Category%20%26%20Brand%20Analysis.png)

### Page 3 – Pricing & Rating Analysis

[![Pricing and Rating Dashboard](Screenshots/pricing-rating.png)](https://github.com/sagarkorii94/Flipkart-E-Commerce-Product-Analytics/blob/main/PowerBi/Pricing%20%26%20Rating%20Analysis.png)

## Project Structure

```text
Flipkart-Ecommerce-Analytics/
│
├── Dataset/
│   └── flipkart_com-Data_Set.csv
│
├── Python/
│   └── Untitled-checkpoint.ipynb
│
├── SQL/
│   └── sql_main.sql
│
├── PowerBI/
│   └── dashboard.pbix
│
├── Screenshots/
│   ├── overview.png
│   ├── category-brand.png
│   └── pricing-rating.png
│
└── README.md
```

## Skills Demonstrated

- Data Cleaning & Preprocessing
- Exploratory Data Analysis (EDA)
- SQL Query Development
- Business Intelligence
- Power BI Dashboard Development
- DAX & Power Query
- Data Visualisation
- Data Validation
- Business Reporting

## Conclusion

This project demonstrates how raw e-commerce product data can be transformed into structured analytical information and interactive business intelligence dashboards.

It showcases practical experience in Python, SQL, and Power BI, with a focus on product catalogue analysis, pricing insights, brand distribution, and data-driven reporting.

---

**Author:** Sagar Kori

**GitHub:** https://github.com/sagarkorii94

**LinkedIn:** https://www.linkedin.com/in/sagar-kori/
