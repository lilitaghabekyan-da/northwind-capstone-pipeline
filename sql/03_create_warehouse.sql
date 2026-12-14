USE northwind_dw;
CREATE TABLE IF NOT EXISTS dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    year INT NOT NULL,
    quarter INT NOT NULL,
    month INT NOT NULL,
    month_name VARCHAR(20) NOT NULL,
    week_number INT NOT NULL,
    day_of_month INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name VARCHAR(20) NOT NULL,
    is_weekend TINYINT(1) NOT NULL,
    fiscal_year INT NOT NULL,
    fiscal_quarter INT NOT NULL
);

SET SESSION cte_max_recursion_depth = 50000;

INSERT IGNORE INTO dim_date (
    date_key, full_date, year, quarter, month, month_name,
    week_number, day_of_month, day_of_week, day_name, is_weekend,
    fiscal_year, fiscal_quarter
)
WITH RECURSIVE dates_cte AS (
    SELECT DATE('1990-01-01') AS dt
    UNION ALL
    SELECT DATE_ADD(dt, INTERVAL 1 DAY)
    FROM dates_cte
    WHERE dt < DATE('2050-12-31')
)
SELECT
    CAST(DATE_FORMAT(dt, '%Y%m%d') AS UNSIGNED) AS date_key,
    dt AS full_date,
    YEAR(dt) AS year,
    QUARTER(dt) AS quarter,
    MONTH(dt) AS month,
    MONTHNAME(dt) AS month_name,
    WEEK(dt, 3) AS week_number,
    DAY(dt) AS day_of_month,
    DAYOFWEEK(dt) AS day_of_week,
    DAYNAME(dt) AS day_name,
    CASE WHEN DAYOFWEEK(dt) IN (1, 7) THEN 1 ELSE 0 END AS is_weekend,
    CASE WHEN MONTH(dt) >= 7 THEN YEAR(dt) + 1 ELSE YEAR(dt) END AS fiscal_year,
    CASE
        WHEN MONTH(dt) IN (7, 8, 9) THEN 1
        WHEN MONTH(dt) IN (10, 11, 12) THEN 2
        WHEN MONTH(dt) IN (1, 2, 3) THEN 3
        ELSE 4
    END AS fiscal_quarter
FROM dates_cte;

INSERT IGNORE INTO dim_date (
    date_key, full_date, year, quarter, month, month_name,
    week_number, day_of_month, day_of_week, day_name, is_weekend,
    fiscal_year, fiscal_quarter
)
SELECT
    99991231 AS date_key,
    DATE('9999-12-31') AS full_date,
    9999 AS year,
    4 AS quarter,
    12 AS month,
    MONTHNAME(DATE('9999-12-31')) AS month_name,
    WEEK(DATE('9999-12-31'), 3) AS week_number,
    31 AS day_of_month,
    DAYOFWEEK(DATE('9999-12-31')) AS day_of_week,
    DAYNAME(DATE('9999-12-31')) AS day_name,
    CASE WHEN DAYOFWEEK(DATE('9999-12-31')) IN (1, 7) THEN 1 ELSE 0 END AS is_weekend,
    10000 AS fiscal_year,
    2 AS fiscal_quarter;
    
    CREATE TABLE IF NOT EXISTS fact_sales (
    sales_sk BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    customer_sk INT NULL,
    employee_sk INT NULL,
    product_sk INT NULL,
    supplier_sk INT NULL,
    shipper_sk INT NULL,
    order_date_key INT NOT NULL,
    required_date_key INT NOT NULL,
    shipped_date_key INT NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    quantity INT NOT NULL DEFAULT 0,
    discount DECIMAL(6, 4) NOT NULL DEFAULT 0.0000,
    gross_amount DECIMAL(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount DECIMAL(14, 2) NOT NULL DEFAULT 0.00,
    net_amount DECIMAL(14, 2) NOT NULL DEFAULT 0.00,
    freight DECIMAL(12, 2) NULL,
    ship_city VARCHAR(100) NULL,
    ship_region VARCHAR(100) NULL,
    ship_country VARCHAR(100) NULL,
    UNIQUE KEY uq_fact_sales_order_product (order_id, product_id),
    CONSTRAINT fk_fact_sales_customer FOREIGN KEY (customer_sk) REFERENCES dim_customer(customer_sk),
    CONSTRAINT fk_fact_sales_employee FOREIGN KEY (employee_sk) REFERENCES dim_employee(employee_sk),
    CONSTRAINT fk_fact_sales_product FOREIGN KEY (product_sk) REFERENCES dim_product(product_sk),
    CONSTRAINT fk_fact_sales_supplier FOREIGN KEY (supplier_sk) REFERENCES dim_supplier(supplier_sk),
    CONSTRAINT fk_fact_sales_shipper FOREIGN KEY (shipper_sk) REFERENCES dim_shipper(shipper_sk),
    CONSTRAINT fk_fact_sales_order_date FOREIGN KEY (order_date_key) REFERENCES dim_date(date_key),
    CONSTRAINT fk_fact_sales_required_date FOREIGN KEY (required_date_key) REFERENCES dim_date(date_key),
    CONSTRAINT fk_fact_sales_shipped_date FOREIGN KEY (shipped_date_key) REFERENCES dim_date(date_key)
);