USE northwind_stg;

CREATE TABLE IF NOT EXISTS categories (
    categoryID VARCHAR(50),
    categoryName VARCHAR(255),
    description TEXT,
    picture MEDIUMTEXT
);

CREATE TABLE IF NOT EXISTS customers (
    customerID VARCHAR(50),
    companyName VARCHAR(255),
    contactName VARCHAR(255),
    contactTitle VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postalCode VARCHAR(50),
    country VARCHAR(100),
    phone VARCHAR(100),
    fax VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS employee_territories (
    employeeID VARCHAR(50),
    territoryID VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS employees (
    employeeID VARCHAR(50),
    lastName VARCHAR(100),
    firstName VARCHAR(100),
    title VARCHAR(255),
    titleOfCourtesy VARCHAR(50),
    birthDate VARCHAR(100),
    hireDate VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postalCode VARCHAR(50),
    country VARCHAR(100),
    homePhone VARCHAR(100),
    extension VARCHAR(50),
    photo MEDIUMTEXT,
    notes TEXT,
    reportsTo VARCHAR(50),
    photoPath VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS order_details (
    orderID VARCHAR(50),
    productID VARCHAR(50),
    unitPrice VARCHAR(50),
    quantity VARCHAR(50),
    discount VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS orders (
    orderID VARCHAR(50),
    customerID VARCHAR(50),
    employeeID VARCHAR(50),
    orderDate VARCHAR(100),
    requiredDate VARCHAR(100),
    shippedDate VARCHAR(100),
    shipVia VARCHAR(50),
    freight VARCHAR(50),
    shipName VARCHAR(255),
    shipAddress VARCHAR(255),
    shipCity VARCHAR(100),
    shipRegion VARCHAR(100),
    shipPostalCode VARCHAR(50),
    shipCountry VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS products (
    productID VARCHAR(50),
    productName VARCHAR(255),
    supplierID VARCHAR(50),
    categoryID VARCHAR(50),
    quantityPerUnit VARCHAR(255),
    unitPrice VARCHAR(50),
    unitsInStock VARCHAR(50),
    unitsOnOrder VARCHAR(50),
    reorderLevel VARCHAR(50),
    discontinued VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS regions (
    regionID VARCHAR(50),
    regionDescription VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS shippers (
    shipperID VARCHAR(50),
    companyName VARCHAR(255),
    phone VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS suppliers (
    supplierID VARCHAR(50),
    companyName VARCHAR(255),
    contactName VARCHAR(255),
    contactTitle VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postalCode VARCHAR(50),
    country VARCHAR(100),
    phone VARCHAR(100),
    fax VARCHAR(100),
    homePage TEXT
);

CREATE TABLE IF NOT EXISTS territories (
    territoryID VARCHAR(50),
    territoryDescription VARCHAR(255),
    regionID VARCHAR(50)
);
