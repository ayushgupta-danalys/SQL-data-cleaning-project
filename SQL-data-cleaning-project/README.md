# SQL Data Cleaning Project – Retail Orders Dataset

## Project Overview
This project demonstrates how raw, messy retail transaction data can be cleaned and prepared using *pure SQL (MySQL)*.  
No Python or external tools were used — all transformations were handled directly in SQL.

---

## Dataset Issues Identified
The raw dataset contained several real-world data quality problems:

- Negative values in quantity
- Missing and NULL values
- Inconsistent date formats
- Duplicate transaction records
- Invalid city entries

---

## Data Cleaning Approach (SQL Only)
The following steps were performed using SQL queries:

- Converted string dates into standard DATE format
- Corrected negative quantities
- Replaced missing values with meaningful defaults
- Removed duplicate records using grouping logic
- Validated numeric fields for consistency

---

## Before and After Comparison
### Raw Data
![Before](screenshot/before.png)

### Cleaned Data
![After](screenshot/after.png)

---

## Key Business Insights
- Electronics category generates the highest revenue
- UPI is the most frequently used payment mode
- Delhi and Mumbai contribute the most transactions
- Certain customers place repeated high-value orders

---

## Tools Used
- MySQL


---

## Conclusion
This project highlights how SQL alone can be effectively used to clean and analyze real-world datasets, ensuring data reliability for further analysis and reporting.