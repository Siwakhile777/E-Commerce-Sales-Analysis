# E-Commerce Sales Analysis Project

## Project Overview
This project analyzes e-commerce sales data using Python, SQL, and Tableau to provide actionable business insights.

**Project Status:** Complete  
**Analysis Date:** November 09, 2025

## Key Findings

### Revenue Metrics
- Total Revenue: 8887208.89
- Total Orders: 18532
- Average Order Value: 479.56

### Customer Metrics
- Total Customers: 4338
- Customer Lifetime Value: 2048.69
- Repeat Customer Rate: 65.58%
- Repeat Customers: 2845

### Product & Volume
- Total Items Sold: 5152002
- Average Items per Order: 278.01
- Data Records: 392692

## Project Structure

```
E-Commerce-Sales-Analysis/
├── README.md (this file)
├── requirements.txt (Python packages)
├── .gitignore (Git configuration)
│
├── data/
│   ├── raw/
│   │   └── ecommerce_sales.csv (original dataset)
│   └── processed/
│       ├── cleaned_sales_data.csv (main cleaned data)
│       ├── monthly_sales.csv (aggregated monthly)
│       ├── product_performance.csv (product analysis)
│       ├── customer_segmentation.csv (customer segments)
│       └── regional_performance.csv (geographic analysis)
│
├── sql/
│   └── queries.sql (8 SQL analysis queries)
│
├── notebooks/
│   └── analysis.ipynb (Jupyter notebook with code)
│
├── visualizations/
│   ├── 01_monthly_revenue_trend.png
│   ├── 02_top_products_revenue.png
│   ├── 03_top_countries_revenue.png
│   ├── 04_customer_analysis.png
│   ├── 05_customer_segments_pie.png
│   └── 06_monthly_orders_trend.png
│
└── reports/
    ├── key_metrics.md (metrics summary)
    ├── data_quality_report.md (data cleaning summary)
    └── insights_summary.md (business insights)
```

## Data Quality

- Original Records: 541909
- Cleaned Records: 392692
- Records Removed: 149217 (27.5%)

### Cleaning Steps Applied:
1. Removed duplicate transactions
2. Removed rows with missing CustomerID
3. Removed invalid quantities (less than or equal to 0)
4. Removed invalid prices (less than or equal to 0)
5. Standardized date formats
6. Created calculated columns

## Generated Visualizations

1. Monthly Revenue Trend - Shows seasonal patterns and growth
2. Top 15 Products by Revenue - Identifies bestsellers
3. Top 15 Countries by Revenue - Geographic distribution
4. Customer Analysis - 4 metrics on customer behavior
5. Customer Segmentation - Distribution across value tiers
6. Monthly Orders Trend - Volume over time

## Technologies Used

- Python: Data processing and analysis
- Pandas: Data manipulation
- Matplotlib & Seaborn: Visualizations
- MySQL: Database analysis
- Tableau: Interactive dashboards
- Google Colab: Cloud environment

## Business Recommendations

Based on this analysis:

1. Focus on top customers: 65.58% repeat rate shows strong retention opportunity
2. Invest in top products: Top 15 products generate significant revenue
3. Geographic expansion: Explore growth in high-performing countries
4. Customer loyalty: Implement VIP program for Premium segment
5. Seasonal planning: Leverage monthly trends for inventory planning

---

Ready to proceed with Tableau dashboard and business recommendations!
