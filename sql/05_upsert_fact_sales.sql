USE northwind_dw;

INSERT INTO fact_sales (
    order_id, product_id, customer_sk, employee_sk, product_sk,
    supplier_sk, shipper_sk, order_date_key, required_date_key, shipped_date_key,
    unit_price, quantity, discount, gross_amount, discount_amount, net_amount,
    freight, ship_city, ship_region, ship_country
)
SELECT
    CAST(TRIM(od.orderID) AS UNSIGNED) AS order_id,
    CAST(TRIM(od.productID) AS UNSIGNED) AS product_id,
    dc.customer_sk,
    de.employee_sk,
    dp.product_sk,
    ds.supplier_sk,
    dsh.shipper_sk,
    COALESCE(d_ord.date_key, 99991231) AS order_date_key,
    COALESCE(d_req.date_key, 99991231) AS required_date_key,
    COALESCE(d_shp.date_key, 99991231) AS shipped_date_key,
    CASE
        WHEN TRIM(od.unitPrice) IS NULL OR TRIM(od.unitPrice) = '' OR UPPER(TRIM(od.unitPrice)) = 'NULL' THEN 0.00
        ELSE CAST(TRIM(od.unitPrice) AS DECIMAL(12, 2))
    END AS unit_price,
    CASE
        WHEN TRIM(od.quantity) IS NULL OR TRIM(od.quantity) = '' OR UPPER(TRIM(od.quantity)) = 'NULL' THEN 0
        ELSE CAST(TRIM(od.quantity) AS UNSIGNED)
    END AS quantity,
    CASE
        WHEN TRIM(od.discount) IS NULL OR TRIM(od.discount) = '' OR UPPER(TRIM(od.discount)) = 'NULL' THEN 0.0000
        ELSE CAST(TRIM(od.discount) AS DECIMAL(6, 4))
    END AS discount,
    ROUND(
        (CASE
            WHEN TRIM(od.unitPrice) IS NULL OR TRIM(od.unitPrice) = '' OR UPPER(TRIM(od.unitPrice)) = 'NULL' THEN 0.00
            ELSE CAST(TRIM(od.unitPrice) AS DECIMAL(12, 2))
        END)
        * (CASE
            WHEN TRIM(od.quantity) IS NULL OR TRIM(od.quantity) = '' OR UPPER(TRIM(od.quantity)) = 'NULL' THEN 0
            ELSE CAST(TRIM(od.quantity) AS UNSIGNED)
        END),
        2
    ) AS gross_amount,
    ROUND(
        (CASE
            WHEN TRIM(od.unitPrice) IS NULL OR TRIM(od.unitPrice) = '' OR UPPER(TRIM(od.unitPrice)) = 'NULL' THEN 0.00
            ELSE CAST(TRIM(od.unitPrice) AS DECIMAL(12, 2))
        END)
        * (CASE
            WHEN TRIM(od.quantity) IS NULL OR TRIM(od.quantity) = '' OR UPPER(TRIM(od.quantity)) = 'NULL' THEN 0
            ELSE CAST(TRIM(od.quantity) AS UNSIGNED)
        END)
        * (CASE
            WHEN TRIM(od.discount) IS NULL OR TRIM(od.discount) = '' OR UPPER(TRIM(od.discount)) = 'NULL' THEN 0.0000
            ELSE CAST(TRIM(od.discount) AS DECIMAL(6, 4))
        END),
        2
    ) AS discount_amount,
    ROUND(
        ((CASE
            WHEN TRIM(od.unitPrice) IS NULL OR TRIM(od.unitPrice) = '' OR UPPER(TRIM(od.unitPrice)) = 'NULL' THEN 0.00
            ELSE CAST(TRIM(od.unitPrice) AS DECIMAL(12, 2))
        END)
        * (CASE
            WHEN TRIM(od.quantity) IS NULL OR TRIM(od.quantity) = '' OR UPPER(TRIM(od.quantity)) = 'NULL' THEN 0
            ELSE CAST(TRIM(od.quantity) AS UNSIGNED)
        END))
        * (1 - (CASE
            WHEN TRIM(od.discount) IS NULL OR TRIM(od.discount) = '' OR UPPER(TRIM(od.discount)) = 'NULL' THEN 0.0000
            ELSE CAST(TRIM(od.discount) AS DECIMAL(6, 4))
        END)),
        2
    ) AS net_amount,
    CASE
        WHEN TRIM(o.freight) IS NULL OR TRIM(o.freight) = '' OR UPPER(TRIM(o.freight)) = 'NULL' THEN NULL
        ELSE CAST(TRIM(o.freight) AS DECIMAL(12, 2))
    END AS freight,
    CASE
        WHEN TRIM(o.shipCity) IS NULL OR TRIM(o.shipCity) = '' OR UPPER(TRIM(o.shipCity)) = 'NULL' THEN NULL
        ELSE TRIM(o.shipCity)
    END AS ship_city,
    CASE
        WHEN TRIM(o.shipRegion) IS NULL OR TRIM(o.shipRegion) = '' OR UPPER(TRIM(o.shipRegion)) = 'NULL' THEN NULL
        ELSE TRIM(o.shipRegion)
    END AS ship_region,
    CASE
        WHEN TRIM(o.shipCountry) IS NULL OR TRIM(o.shipCountry) = '' OR UPPER(TRIM(o.shipCountry)) = 'NULL' THEN NULL
        ELSE TRIM(o.shipCountry)
    END AS ship_country
FROM northwind_stg.order_details od
INNER JOIN northwind_stg.orders o
    ON TRIM(od.orderID) = TRIM(o.orderID)
LEFT JOIN dim_customer dc
    ON CASE
        WHEN TRIM(o.customerID) IS NULL OR TRIM(o.customerID) = '' OR UPPER(TRIM(o.customerID)) = 'NULL' THEN NULL
        ELSE TRIM(o.customerID)
    END = dc.customer_id
LEFT JOIN dim_employee de
    ON CASE
        WHEN TRIM(o.employeeID) IS NULL OR TRIM(o.employeeID) = '' OR UPPER(TRIM(o.employeeID)) = 'NULL' THEN NULL
        ELSE CAST(TRIM(o.employeeID) AS UNSIGNED)
    END = de.employee_id
LEFT JOIN dim_product dp
    ON CASE
        WHEN TRIM(od.productID) IS NULL OR TRIM(od.productID) = '' OR UPPER(TRIM(od.productID)) = 'NULL' THEN NULL
        ELSE CAST(TRIM(od.productID) AS UNSIGNED)
    END = dp.product_id
LEFT JOIN dim_supplier ds
    ON dp.supplier_id = ds.supplier_id
LEFT JOIN dim_shipper dsh
    ON CASE
        WHEN TRIM(o.shipVia) IS NULL OR TRIM(o.shipVia) = '' OR UPPER(TRIM(o.shipVia)) = 'NULL' THEN NULL
        ELSE CAST(TRIM(o.shipVia) AS UNSIGNED)
    END = dsh.shipper_id
LEFT JOIN dim_date d_ord
    ON CASE
        WHEN TRIM(o.orderDate) IS NULL OR TRIM(o.orderDate) = '' OR UPPER(TRIM(o.orderDate)) = 'NULL' THEN 99991231
        ELSE CAST(DATE_FORMAT(DATE(STR_TO_DATE(LEFT(TRIM(o.orderDate), 10), '%Y-%m-%d')), '%Y%m%d') AS UNSIGNED)
    END = d_ord.date_key
LEFT JOIN dim_date d_req
    ON CASE
        WHEN TRIM(o.requiredDate) IS NULL OR TRIM(o.requiredDate) = '' OR UPPER(TRIM(o.requiredDate)) = 'NULL' THEN 99991231
        ELSE CAST(DATE_FORMAT(DATE(STR_TO_DATE(LEFT(TRIM(o.requiredDate), 10), '%Y-%m-%d')), '%Y%m%d') AS UNSIGNED)
    END = d_req.date_key
LEFT JOIN dim_date d_shp
    ON CASE
        WHEN TRIM(o.shippedDate) IS NULL OR TRIM(o.shippedDate) = '' OR UPPER(TRIM(o.shippedDate)) = 'NULL' THEN 99991231
        ELSE CAST(DATE_FORMAT(DATE(STR_TO_DATE(LEFT(TRIM(o.shippedDate), 10), '%Y-%m-%d')), '%Y%m%d') AS UNSIGNED)
    END = d_shp.date_key
WHERE TRIM(od.orderID) IS NOT NULL
  AND TRIM(od.orderID) <> ''
  AND UPPER(TRIM(od.orderID)) <> 'NULL'
  AND TRIM(od.productID) IS NOT NULL
  AND TRIM(od.productID) <> ''
  AND UPPER(TRIM(od.productID)) <> 'NULL'
ON DUPLICATE KEY UPDATE
    customer_sk = VALUES(customer_sk),
    employee_sk = VALUES(employee_sk),
    product_sk = VALUES(product_sk),
    supplier_sk = VALUES(supplier_sk),
    shipper_sk = VALUES(shipper_sk),
    order_date_key = VALUES(order_date_key),
    required_date_key = VALUES(required_date_key),
    shipped_date_key = VALUES(shipped_date_key),
    unit_price = VALUES(unit_price),
    quantity = VALUES(quantity),
    discount = VALUES(discount),
    gross_amount = VALUES(gross_amount),
    discount_amount = VALUES(discount_amount),
    net_amount = VALUES(net_amount),
    freight = VALUES(freight),
    ship_city = VALUES(ship_city),
    ship_region = VALUES(ship_region),
    ship_country = VALUES(ship_country);