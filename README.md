# Sales Analytics Dashboard

A data analytics project by **Vinay Nelluri** analysing 12,000 sales records (2025–2026) using Python, SQL, Excel and Power BI-ready summary tables.

> Note: The dataset is a realistic sample dataset created for learning and portfolio demonstration.

## Key Findings
- **Total orders:** 12,000
- **Total revenue:** ₹20.56 crore
- **Total profit:** ₹5.78 crore
- **Top category:** Electronics — ₹15.50 crore revenue
- **Top region:** South — ₹5.68 crore revenue

## Dashboard
![Monthly Revenue](images/monthly_revenue.png)
![Revenue by Category](images/revenue_by_category.png)
![Revenue by Region](images/revenue_by_region.png)

## Tools Used
- Python (Pandas, Matplotlib)
- SQL
- Microsoft Excel
- Power BI (summary tables are ready to import)

## Project Structure
- `data/sales_data.csv` — 12,000 sales records
- `data/monthly_summary.csv`, `category_summary.csv`, `region_summary.csv`, `product_summary.csv`
- `excel/sales_dashboard.xlsx` — Excel dashboard with KPIs and raw data
- `sql/sales_queries.sql` — SQL analysis queries
- `analysis.py` — Python analysis script
- `images/` — Dashboard charts

## How to Run
```bash
pip install pandas matplotlib openpyxl
python analysis.py
```

## Business Questions Answered
1. Which category gives the highest revenue and profit?
2. Which region performs best?
3. How does revenue change month by month?
4. Which products sell the most?
5. Which sales channel and payment method are most used?

## Author
Vinay Nelluri — B.Tech CSE (Data Science) 2027  
LinkedIn: https://www.linkedin.com/in/vinay-nelluri-a833272a4  
GitHub: https://github.com/NelluriVinay
