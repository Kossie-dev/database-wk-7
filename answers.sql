-- Assignment Questions
-- 1. Achieving 1NF(First Normal Form)
SELECT
    pd.OrderID,
    pd.CustomerName,
    split_products.value AS Product
FROM
    ProductDetail AS pd
CROSS APPLY
    STRING_SPLIT(o.Products, ',') AS split_products;

-- 2. Achieving 2NF(Second Normal Form)
-- Step 1: Creatinga new "Customers" table to store the customer-related data
CREATE TABLE Customers AS
SELECT DISTINCT
    OrderID,
    CustomerName
FROM
    OrderDetails;

-- Step 2: Creating a new "OrderProducts" table to store the order-related data
CREATE TABLE OrderProducts AS
SELECT
    OrderID,
    Product,
    Quantity
FROM
    OrderDetails;
