# Power BI Dashboard — E-Commerce Sales Overview

Load `data/cleaned_ecommerce_sales.csv` in Power BI Desktop (Get Data → Text/CSV). Set Order_Date to Date, Quantity to Whole Number, Unit_Price and Revenue to Decimal Number. Import theme `DA001_PowerBI_Theme.json` and create measures from `DA001_DAX_Measures.txt`.

Page layout:
- Header: ABC Technologies | E-Commerce Sales Overview
- KPI cards: Total Revenue, Total Units, Cleaned Transactions, Complete Revenue Orders, Average Revenue per Complete Order
- Column chart: Clean_Product by Total Revenue
- Bar chart: Clean_City by Total Revenue
- Detail table: Order_ID, Order_Date, Clean_Customer_Name, Clean_City, Clean_Product, Quantity, Unit_Price, Revenue, Revenue_Status
- Slicers: Order_Date, Clean_City, Clean_Product

Preserve blank revenue values for incomplete transactions. Save final native report as `DA001_Ecommerce_Sales_Dashboard.pbix`.
