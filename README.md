# DA001 — E-Commerce Sales Analysis
**ABC Technologies Pvt Ltd | Junior Data Analyst Assignment**

## Deliverables
- Excel workbook: `excel/DA001_Ecommerce_Sales_Submission.xlsx`
- MySQL script: `sql/DA001_Ecommerce_Analysis.sql`
- Python script: `python/ecommerce_analysis.py`
- Jupyter Notebook: `notebooks/DA001_Ecommerce_Sales_Analysis.ipynb`
- Power BI assets: cleaned CSV in `data/`, DAX measures, theme and dashboard specification in `powerbi/`
- Submission report and data dictionary in `documentation/`
- KPI and category reports in `reports/`

## Validated results
20 raw rows; 19 cleaned transactions; 17 complete revenue orders; 39 total units; ₹486,000 total revenue; ₹28,588.24 average revenue per complete order; one exact duplicate removed.

## Data quality
Missing customer name (Order_ID 1005), quantity (1016), and unit price (1018) remain missing. Revenue remains blank when required inputs are missing. Slash dates are interpreted DD/MM/YYYY based on the December 2026 sequence; confirm with the source owner for production use.

## Run SQL (MySQL 8.0)
1. Open `sql/DA001_Ecommerce_Analysis.sql` in MySQL Workbench.
2. Run SECTION 1 only to create the database and empty `staging_raw` table.
3. Use Table Data Import Wizard to import `data/raw_ecommerce_sales.csv` into `da001_ecommerce.staging_raw`.
4. Confirm 20 rows were imported, then run SECTION 2 and SECTION 3.
The script preserves the staging table and removes only exact duplicate rows from the cleaned output.

## Run Python
`pip install -r requirements.txt` then `python python/ecommerce_analysis.py` from project root. Or open the notebook in Jupyter.

## Power BI
The package includes Power BI-ready data, DAX measures, a theme and dashboard layout. A native `.pbix` file must be saved from Power BI Desktop, which is not available in this file-generation environment.
