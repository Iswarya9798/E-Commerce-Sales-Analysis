| Field | Description | Treatment |
|---|---|---|
| Order_ID | Order identifier | Preserved as source |
| Order_Date | Order date | Parsed; slash dates interpreted DD/MM/YYYY |
| Customer_Name | Source customer name | Missing stays blank |
| City | Source city | Cleaned city field standardized to Bengaluru/Chennai/Coimbatore/Madurai |
| Product | Source product | Cleaned product in title case |
| Quantity | Units | Numeric; missing stays blank |
| Unit_Price | Unit price (INR) | Numeric; missing stays blank |
| Revenue | Quantity × Unit_Price | Blank if either input missing |
