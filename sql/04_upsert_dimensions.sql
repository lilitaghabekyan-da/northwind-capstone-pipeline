USE northwind_dw;

INSERT INTO dim_customer (
    customer_id, company_name, contact_name, contact_title,
    address, city, region, postal_code, country, phone, fax
)
SELECT
    CASE WHEN TRIM(customerID) IS NULL OR TRIM(customerID) = '' OR UPPER(TRIM(customerID)) = 'NULL' THEN NULL ELSE TRIM(customerID) END,
    CASE WHEN TRIM(companyName) IS NULL OR TRIM(companyName) = '' OR UPPER(TRIM(companyName)) = 'NULL' THEN NULL ELSE TRIM(companyName) END,
    CASE WHEN TRIM(contactName) IS NULL OR TRIM(contactName) = '' OR UPPER(TRIM(contactName)) = 'NULL' THEN NULL ELSE TRIM(contactName) END,
    CASE WHEN TRIM(contactTitle) IS NULL OR TRIM(contactTitle) = '' OR UPPER(TRIM(contactTitle)) = 'NULL' THEN NULL ELSE TRIM(contactTitle) END,
    CASE WHEN TRIM(address) IS NULL OR TRIM(address) = '' OR UPPER(TRIM(address)) = 'NULL' THEN NULL ELSE TRIM(address) END,
    CASE WHEN TRIM(city) IS NULL OR TRIM(city) = '' OR UPPER(TRIM(city)) = 'NULL' THEN NULL ELSE TRIM(city) END,
    CASE WHEN TRIM(region) IS NULL OR TRIM(region) = '' OR UPPER(TRIM(region)) = 'NULL' THEN NULL ELSE TRIM(region) END,
    CASE WHEN TRIM(postalCode) IS NULL OR TRIM(postalCode) = '' OR UPPER(TRIM(postalCode)) = 'NULL' THEN NULL ELSE TRIM(postalCode) END,
    CASE WHEN TRIM(country) IS NULL OR TRIM(country) = '' OR UPPER(TRIM(country)) = 'NULL' THEN NULL ELSE TRIM(country) END,
    CASE WHEN TRIM(phone) IS NULL OR TRIM(phone) = '' OR UPPER(TRIM(phone)) = 'NULL' THEN NULL ELSE TRIM(phone) END,
    CASE WHEN TRIM(fax) IS NULL OR TRIM(fax) = '' OR UPPER(TRIM(fax)) = 'NULL' THEN NULL ELSE TRIM(fax) END
FROM northwind_stg.customers
WHERE TRIM(customerID) IS NOT NULL
  AND TRIM(customerID) <> ''
  AND UPPER(TRIM(customerID)) <> 'NULL'
ON DUPLICATE KEY UPDATE
    company_name = VALUES(company_name),
    contact_name = VALUES(contact_name),
    contact_title = VALUES(contact_title),
    address = VALUES(address),
    city = VALUES(city),
    region = VALUES(region),
    postal_code = VALUES(postal_code),
    country = VALUES(country),
    phone = VALUES(phone),
    fax = VALUES(fax);

INSERT INTO dim_employee (
    employee_id, full_name, last_name, first_name, title, title_of_courtesy,
    birth_date, hire_date, city, region, country, reports_to
)
SELECT
    CAST(TRIM(employeeID) AS UNSIGNED),
    NULLIF(
        TRIM(CONCAT_WS(
            ' ',
            CASE WHEN TRIM(firstName) IS NULL OR TRIM(firstName) = '' OR UPPER(TRIM(firstName)) = 'NULL' THEN NULL ELSE TRIM(firstName) END,
            CASE WHEN TRIM(lastName) IS NULL OR TRIM(lastName) = '' OR UPPER(TRIM(lastName)) = 'NULL' THEN NULL ELSE TRIM(lastName) END
        )),
        ''
    ),
    CASE WHEN TRIM(lastName) IS NULL OR TRIM(lastName) = '' OR UPPER(TRIM(lastName)) = 'NULL' THEN NULL ELSE TRIM(lastName) END,
    CASE WHEN TRIM(firstName) IS NULL OR TRIM(firstName) = '' OR UPPER(TRIM(firstName)) = 'NULL' THEN NULL ELSE TRIM(firstName) END,
    CASE WHEN TRIM(title) IS NULL OR TRIM(title) = '' OR UPPER(TRIM(title)) = 'NULL' THEN NULL ELSE TRIM(title) END,
    CASE WHEN TRIM(titleOfCourtesy) IS NULL OR TRIM(titleOfCourtesy) = '' OR UPPER(TRIM(titleOfCourtesy)) = 'NULL' THEN NULL ELSE TRIM(titleOfCourtesy) END,
    CASE
        WHEN TRIM(birthDate) IS NULL OR TRIM(birthDate) = '' OR UPPER(TRIM(birthDate)) = 'NULL' THEN NULL
        ELSE DATE(STR_TO_DATE(LEFT(TRIM(birthDate), 10), '%Y-%m-%d'))
    END,
    CASE
        WHEN TRIM(hireDate) IS NULL OR TRIM(hireDate) = '' OR UPPER(TRIM(hireDate)) = 'NULL' THEN NULL
        ELSE DATE(STR_TO_DATE(LEFT(TRIM(hireDate), 10), '%Y-%m-%d'))
    END,
    CASE WHEN TRIM(city) IS NULL OR TRIM(city) = '' OR UPPER(TRIM(city)) = 'NULL' THEN NULL ELSE TRIM(city) END,
    CASE WHEN TRIM(region) IS NULL OR TRIM(region) = '' OR UPPER(TRIM(region)) = 'NULL' THEN NULL ELSE TRIM(region) END,
    CASE WHEN TRIM(country) IS NULL OR TRIM(country) = '' OR UPPER(TRIM(country)) = 'NULL' THEN NULL ELSE TRIM(country) END,
    CASE
        WHEN TRIM(reportsTo) IS NULL OR TRIM(reportsTo) = '' OR UPPER(TRIM(reportsTo)) = 'NULL' THEN NULL
        ELSE CAST(TRIM(reportsTo) AS UNSIGNED)
    END
FROM northwind_stg.employees
WHERE TRIM(employeeID) IS NOT NULL
  AND TRIM(employeeID) <> ''
  AND UPPER(TRIM(employeeID)) <> 'NULL'
ON DUPLICATE KEY UPDATE
    full_name = VALUES(full_name),
    last_name = VALUES(last_name),
    first_name = VALUES(first_name),
    title = VALUES(title),
    title_of_courtesy = VALUES(title_of_courtesy),
    birth_date = VALUES(birth_date),
    hire_date = VALUES(hire_date),
    city = VALUES(city),
    region = VALUES(region),
    country = VALUES(country),
    reports_to = VALUES(reports_to);

INSERT INTO dim_supplier (
    supplier_id, company_name, contact_name, contact_title, city, region, country
)
SELECT
    CAST(TRIM(supplierID) AS UNSIGNED),
    CASE WHEN TRIM(companyName) IS NULL OR TRIM(companyName) = '' OR UPPER(TRIM(companyName)) = 'NULL' THEN NULL ELSE TRIM(companyName) END,
    CASE WHEN TRIM(contactName) IS NULL OR TRIM(contactName) = '' OR UPPER(TRIM(contactName)) = 'NULL' THEN NULL ELSE TRIM(contactName) END,
    CASE WHEN TRIM(contactTitle) IS NULL OR TRIM(contactTitle) = '' OR UPPER(TRIM(contactTitle)) = 'NULL' THEN NULL ELSE TRIM(contactTitle) END,
    CASE WHEN TRIM(city) IS NULL OR TRIM(city) = '' OR UPPER(TRIM(city)) = 'NULL' THEN NULL ELSE TRIM(city) END,
    CASE WHEN TRIM(region) IS NULL OR TRIM(region) = '' OR UPPER(TRIM(region)) = 'NULL' THEN NULL ELSE TRIM(region) END,
    CASE WHEN TRIM(country) IS NULL OR TRIM(country) = '' OR UPPER(TRIM(country)) = 'NULL' THEN NULL ELSE TRIM(country) END
FROM northwind_stg.suppliers
WHERE TRIM(supplierID) IS NOT NULL
  AND TRIM(supplierID) <> ''
  AND UPPER(TRIM(supplierID)) <> 'NULL'
ON DUPLICATE KEY UPDATE
    company_name = VALUES(company_name),
    contact_name = VALUES(contact_name),
    contact_title = VALUES(contact_title),
    city = VALUES(city),
    region = VALUES(region),
    country = VALUES(country);

INSERT INTO dim_product (
    product_id, product_name, category_id, category_name, supplier_id,
    quantity_per_unit, unit_price, units_in_stock, units_on_order,
    reorder_level, discontinued
)
SELECT
    CAST(TRIM(p.productID) AS UNSIGNED),
    CASE WHEN TRIM(p.productName) IS NULL OR TRIM(p.productName) = '' OR UPPER(TRIM(p.productName)) = 'NULL' THEN NULL ELSE TRIM(p.productName) END,
    CASE
        WHEN TRIM(p.categoryID) IS NULL OR TRIM(p.categoryID) = '' OR UPPER(TRIM(p.categoryID)) = 'NULL' THEN NULL
        ELSE CAST(TRIM(p.categoryID) AS UNSIGNED)
    END,
    CASE WHEN TRIM(c.categoryName) IS NULL OR TRIM(c.categoryName) = '' OR UPPER(TRIM(c.categoryName)) = 'NULL' THEN NULL ELSE TRIM(c.categoryName) END,
    CASE
        WHEN TRIM(p.supplierID) IS NULL OR TRIM(p.supplierID) = '' OR UPPER(TRIM(p.supplierID)) = 'NULL' THEN NULL
        ELSE CAST(TRIM(p.supplierID) AS UNSIGNED)
    END,
    CASE WHEN TRIM(p.quantityPerUnit) IS NULL OR TRIM(p.quantityPerUnit) = '' OR UPPER(TRIM(p.quantityPerUnit)) = 'NULL' THEN NULL ELSE TRIM(p.quantityPerUnit) END,
    CASE
        WHEN TRIM(p.unitPrice) IS NULL OR TRIM(p.unitPrice) = '' OR UPPER(TRIM(p.unitPrice)) = 'NULL' THEN 0.00
        ELSE CAST(TRIM(p.unitPrice) AS DECIMAL(12, 2))
    END,
    CASE
        WHEN TRIM(p.unitsInStock) IS NULL OR TRIM(p.unitsInStock) = '' OR UPPER(TRIM(p.unitsInStock)) = 'NULL' THEN 0
        ELSE CAST(TRIM(p.unitsInStock) AS SIGNED)
    END,
    CASE
        WHEN TRIM(p.unitsOnOrder) IS NULL OR TRIM(p.unitsOnOrder) = '' OR UPPER(TRIM(p.unitsOnOrder)) = 'NULL' THEN 0
        ELSE CAST(TRIM(p.unitsOnOrder) AS SIGNED)
    END,
    CASE
        WHEN TRIM(p.reorderLevel) IS NULL OR TRIM(p.reorderLevel) = '' OR UPPER(TRIM(p.reorderLevel)) = 'NULL' THEN 0
        ELSE CAST(TRIM(p.reorderLevel) AS SIGNED)
    END,
    CASE WHEN TRIM(p.discontinued) IN ('1', 'true', 'True', 'TRUE') THEN 1 ELSE 0 END
FROM northwind_stg.products p
LEFT JOIN northwind_stg.categories c
    ON TRIM(p.categoryID) = TRIM(c.categoryID)
WHERE TRIM(p.productID) IS NOT NULL
  AND TRIM(p.productID) <> ''
  AND UPPER(TRIM(p.productID)) <> 'NULL'
ON DUPLICATE KEY UPDATE
    product_name = VALUES(product_name),
    category_id = VALUES(category_id),
    category_name = VALUES(category_name),
    supplier_id = VALUES(supplier_id),
    quantity_per_unit = VALUES(quantity_per_unit),
    unit_price = VALUES(unit_price),
    units_in_stock = VALUES(units_in_stock),
    units_on_order = VALUES(units_on_order),
    reorder_level = VALUES(reorder_level),
    discontinued = VALUES(discontinued);

INSERT INTO dim_shipper (
    shipper_id, company_name, phone
)
SELECT
    CAST(TRIM(shipperID) AS UNSIGNED),
    CASE WHEN TRIM(companyName) IS NULL OR TRIM(companyName) = '' OR UPPER(TRIM(companyName)) = 'NULL' THEN NULL ELSE TRIM(companyName) END,
    CASE WHEN TRIM(phone) IS NULL OR TRIM(phone) = '' OR UPPER(TRIM(phone)) = 'NULL' THEN NULL ELSE TRIM(phone) END
FROM northwind_stg.shippers
WHERE TRIM(shipperID) IS NOT NULL
  AND TRIM(shipperID) <> ''
  AND UPPER(TRIM(shipperID)) <> 'NULL'
ON DUPLICATE KEY UPDATE
    company_name = VALUES(company_name),
    phone = VALUES(phone);
