DROP TABLE IF EXISTS ProductDetail;
CREATE TABLE ProductDetail (
  OrderID INT PRIMARY KEY,
  CustomerName VARCHAR(100),
  Products TEXT
);

INSERT INTO ProductDetail (OrderID, CustomerName, Products) VALUES
(101, 'John Doe',    'Laptop, Mouse'),
(102, 'Jane Smith',  'Tablet, Keyboard, Mouse'),
(103, 'Emily Clark', 'Phone');

DROP TABLE IF EXISTS ProductItem;
CREATE TABLE ProductItem (
  OrderID INT,
  CustomerName VARCHAR(100),
  Product VARCHAR(100),
  PRIMARY KEY (OrderID, Product)
);

INSERT INTO ProductItem (OrderID, CustomerName, Product)
SELECT pd.OrderID,
       pd.CustomerName,
       TRIM(jt.product) AS Product
FROM ProductDetail pd
CROSS JOIN JSON_TABLE(
  CONCAT('["', REPLACE(pd.Products, ', ', '","'), '"]'),
  '$[*]' COLUMNS (product VARCHAR(100) PATH '$')
) AS jt;

-- 4) Verify result
SELECT * FROM ProductItem ORDER BY OrderID, Product;

DROP TABLE IF EXISTS OrderDetailsRaw;
CREATE TABLE OrderDetailsRaw (
  OrderID INT,
  CustomerName VARCHAR(100),
  Product VARCHAR(100),
  Quantity INT
);

INSERT INTO OrderDetailsRaw (OrderID, CustomerName, Product, Quantity) VALUES
(101, 'John Doe',   'Laptop',   2),
(101, 'John Doe',   'Mouse',    1),
(102, 'Jane Smith', 'Tablet',   3),
(102, 'Jane Smith', 'Keyboard', 1),
(102, 'Jane Smith', 'Mouse',    2),
(103, 'Emily Clark','Phone',    1);

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  CustomerName VARCHAR(100)
);

DROP TABLE IF EXISTS OrderItems;
CREATE TABLE OrderItems (
  OrderID INT,
  Product VARCHAR(100),
  Quantity INT,
  PRIMARY KEY (OrderID, Product),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

INSERT INTO Orders (OrderID, CustomerName)
SELECT DISTINCT OrderID, CustomerName
FROM OrderDetailsRaw;

INSERT INTO OrderItems (OrderID, Product, Quantity)
SELECT OrderID, Product, Quantity
FROM OrderDetailsRaw;

SELECT * FROM Orders ORDER BY OrderID;
SELECT * FROM OrderItems ORDER BY OrderID, Product;

