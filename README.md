# E-commerce Customer Retention Analysis
Analyzing customer retention, repeat purchase behavior, and customer segmentation using SQL, Python, and Power BI.

## Business Problem

Customer retention is one of the most important drivers of long-term business growth. Acquiring new customers is expensive, making it critical for e-commerce companies to understand repeat purchase behavior and customer loyalty.

This project analyzes customer retention patterns, repeat purchases, and customer segmentation to identify opportunities for improving long-term customer engagement.

## Project Objective

The goal of this project is to:

- Measure customer retention and repeat purchase behavior
- Perform cohort retention analysis
- Segment customers using RFM analysis
- Identify high-value and low-engagement customer groups
- Build an interactive Power BI dashboard for business insights

## Dataset

Dataset: Brazilian E-commerce Public Dataset by Olist

The dataset contains information about:
- Orders
- Customers
- Payments
- Reviews
- Products

Total records analyzed:
- ~100K orders
- ~90K+ customers

## Tools & Technologies

- SQL (PostgreSQL)
- Python (Pandas, Matplotlib)
- Power BI
- VS Code
- DBeaver

## Project Workflow

1. Data cleaning and preprocessing using SQL
2. Customer retention and repeat purchase analysis
3. Cohort retention analysis
4. Customer segmentation using RFM analysis
5. Data visualization using Python
6. Interactive dashboard creation in Power BI

## Key Analyses
### Repeat Purchase Analysis

Calculated repeat purchase rate to evaluate customer retention performance and identify the percentage of customers making multiple purchases.

### Cohort Retention Analysis

Used cohort analysis to track customer retention over time based on first purchase month.

### RFM Customer Segmentation

Segmented customers based on:
- Recency
- Frequency
- Monetary value

Custom scoring logic was implemented due to low variation in purchase frequency.

## Dashboard Preview

### Executive Summary
![Executive Summary](images/dashboard_page1.png)

### Retention Analysis
![Retention Analysis](images/dashboard_page2.png)

### Customer Segmentation
![Customer Segmentation](images/dashboard_page3.png)

## Python Visualizations

### Cohort Retention Heatmap
![Python Heatmap](images/cohort_retention_heatmap.png)


## Key Insights

- Repeat purchase rate was below 3%, indicating extremely weak customer retention
- Retention drops sharply after the first purchase across nearly all cohorts
- Most customers are low-frequency buyers with only one purchase
- A small “Champion” segment contributes significantly higher customer value
- Customer segmentation is driven more by spending behavior than repeat purchasing frequency

## Business Recommendations

- Improve first 30-day customer engagement
- Introduce loyalty and rewards programs
- Target repeat purchase campaigns for one-time buyers
- Re-engage at-risk customers through personalized marketing
- Focus retention efforts on high-value customer segments

## Project Structure

```text
Ecommerce-Customer-Retention-Analysis/
│
├── data/
├── data_cleaned/
├── images/
├── powerbi/
├── python/
├── sql/
├── README.md
```

## How to Run

1. Import raw CSV files into PostgreSQL
2. Run SQL scripts in the `sql/` folder
3. Run Python notebooks in the `python/` folder
4. Open Power BI dashboard in the `powerbi/` folder

## Future Improvements

- Add customer lifetime value (CLV) analysis
- Build predictive churn models
- Automate reporting pipeline
- Deploy dashboard to Power BI Service