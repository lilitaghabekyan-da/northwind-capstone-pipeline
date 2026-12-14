# Northwind Capstone Pipeline

End-to-end ETL, statistical analysis, and Power BI pipeline on Northwind (`northwind_stg` and `northwind_dw`).

## Setup & Run

1. Install dependencies:
   `pip install -r requirements.txt`
2. Configure database settings in `.env` (do not commit `.env` to Git).
3. Run the master pipeline (idempotent):
   `python run_pipeline.py`

## Database Schema Architecture

* **Staging (`stg`):** Raw Northwind CSV extracts loaded into staging tables for repeatable processing.
* **Warehouse Star Schema (`dw`):**
  * **Fact Table:** `dw.fact_sales` storing transactional sales metrics and foreign/surrogate keys.
  * **Dimension Tables:** `dw.dim_date` (generated through `9999-12-31`), `dw.dim_product`, `dw.dim_customer`, and supporting dimensions (`dim_employee`, `dim_shipper`, `dim_supplier`, etc.).

## Statistical Highlights

* Discounted lines show higher order quantities than non-discounted lines (p < 0.001).
* Net revenue differs significantly across categories (p < 0.001), led by Beverages and Dairy Products in total net revenue and Meat/Poultry in average line value.

## Business Recommendations

* **Targeted Promotions:** Use volume-driving discounts selectively where order quantity grows without hurting net revenue margin.
* **Category Focus:** Prioritize inventory availability and merchandising for top revenue drivers (Beverages, Dairy Products) and high-average-value lines (Meat/Poultry).
* **Scenario Testing:** Use the Power BI What-If model to test price and discount adjustments before rolling out changes.

## Power BI

* Report & Project: `reports/northwind_executive_dashboard.pbix` and `reports/northwind_executive_dashboard.pbip` (with `.Report` and `.SemanticModel` folders).
* Theme: `reports/custom_theme_northwind_dashboard.json`.