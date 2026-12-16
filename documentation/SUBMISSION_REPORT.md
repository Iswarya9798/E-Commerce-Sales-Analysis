# Project Submission Report

## Objective
Clean and analyze the supplied e-commerce sales data for ABC Technologies Pvt Ltd.

## Completed work
- Preserved the original source data and created an analytical copy.
- Removed one exact duplicate transaction row.
- Standardized dates, city names, and product capitalization.
- Kept missing customer, quantity, and unit-price values blank; no business data was invented.
- Calculated revenue only where quantity and unit price were both available.
- Prepared executive KPIs and product, city, customer, and order-level analysis.
- Prepared MySQL queries, a Python analysis script, and a Jupyter Notebook.
- Prepared Power BI-ready data, DAX measures, and a dashboard theme/layout specification.

## Results
| KPI | Value |
|---|---:|
| Raw source rows | 20 |
| Cleaned transactions | 19 |
| Complete revenue orders | 17 |
| Total units | 39 |
| Total revenue | ₹486,000 |
| Average revenue per complete order | ₹28,588.24 |
| Exact duplicate rows removed | 1 |

## Data issues requiring source-owner clarification
- Customer name missing for Order_ID 1005.
- Quantity missing for Order_ID 1016.
- Unit price missing for Order_ID 1018.
- Confirm DD/MM/YYYY interpretation for slash-formatted dates.

## Conclusion
The supplied dataset has been cleaned and analyzed while preserving source data and avoiding unsupported imputation. The deliverables provide reproducible Excel, SQL, and Python analysis with Power BI-ready inputs.
