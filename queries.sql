use northwind;

SELECT ProductID, ProductName, UnitPrice, CategoryName
FROM products
         JOIN categories on products.CategoryID = categories.CategoryID
ORDER BY categories.CategoryName ASC, products.ProductName;

SELECT ProductID, ProductName, UnitPrice, CompanyName
FROM products
         JOIN suppliers ON products.SupplierID = suppliers.SupplierID
WHERE products.UnitPrice > 75
ORDER BY products.ProductName ASC;

SELECT ProductID, ProductName, UnitPrice, CategoryName, CompanyName
FROM products
         JOIN categories on products.CategoryID = categories.CategoryID
         JOIN suppliers on products.SupplierID = suppliers.SupplierID
ORDER BY products.ProductName;

SELECT products.ProductName, categories.CategoryName, products.UnitPrice
FROM products
         JOIN categories ON products.CategoryID = categories.CategoryID
WHERE products.UnitPrice = (
    SELECT MAX(UnitPrice)
    FROM products
);

SELECT OrderID, ShipName, ShipAddress, CompanyName, ShipCountry
FROM orders
         JOIN shippers ON  orders.ShipVia = shippers.ShipperID
WHERE orders.ShipCountry = 'Germany';

SELECT orders.OrderID, orders.OrderDate, orders.ShipName, orders.ShipAddress, ProductName
FROM orders
         JOIN `order details` od ON orders.OrderID = od.OrderID
         JOIN products ON od.ProductID = products.ProductID
WHERE products.ProductName = 'Sasquatch Ale';


