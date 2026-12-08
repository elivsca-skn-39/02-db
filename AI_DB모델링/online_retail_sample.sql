-- Source: online_retail.csv; InvoiceDate is month/day/year.
-- Selected whole invoices: 536365 (7 lines), 536366 (2 lines).
-- Run once on the local training database using skn_ai.
USE menudb;

CREATE TABLE customers (
    CustomerID VARCHAR(20) NOT NULL,
    PRIMARY KEY (CustomerID)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE products (
    StockCode VARCHAR(20) NOT NULL,
    ProductName VARCHAR(255) NOT NULL,
    PRIMARY KEY (StockCode)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE orders (
    InvoiceNo VARCHAR(20) NOT NULL,
    InvoiceDate DATETIME NOT NULL,
    CustomerID VARCHAR(20) NOT NULL,
    PRIMARY KEY (InvoiceNo),
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (CustomerID) REFERENCES customers (CustomerID)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

CREATE TABLE order_details (
    InvoiceNo VARCHAR(20) NOT NULL,
    StockCode VARCHAR(20) NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (InvoiceNo, StockCode),
    CONSTRAINT fk_order_details_order
        FOREIGN KEY (InvoiceNo) REFERENCES orders (InvoiceNo),
    CONSTRAINT fk_order_details_product
        FOREIGN KEY (StockCode) REFERENCES products (StockCode)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

START TRANSACTION;

INSERT INTO customers (CustomerID) VALUES ('17850');

INSERT INTO products (StockCode, ProductName) VALUES
('85123A', 'WHITE HANGING HEART T-LIGHT HOLDER'),
('71053', 'WHITE METAL LANTERN'),
('84406B', 'CREAM CUPID HEARTS COAT HANGER'),
('84029G', 'KNITTED UNION FLAG HOT WATER BOTTLE'),
('84029E', 'RED WOOLLY HOTTIE WHITE HEART.'),
('22752', 'SET 7 BABUSHKA NESTING BOXES'),
('21730', 'GLASS STAR FROSTED T-LIGHT HOLDER'),
('22633', 'HAND WARMER UNION JACK'),
('22632', 'HAND WARMER RED POLKA DOT');

INSERT INTO orders (InvoiceNo, InvoiceDate, CustomerID) VALUES
('536365', '2010-12-01 08:26:00', '17850'),
('536366', '2010-12-01 08:28:00', '17850');

INSERT INTO order_details (InvoiceNo, StockCode, Quantity, UnitPrice) VALUES
('536365', '85123A', 6, 2.55),
('536365', '71053', 6, 3.39),
('536365', '84406B', 8, 2.75),
('536365', '84029G', 6, 3.39),
('536365', '84029E', 6, 3.39),
('536365', '22752', 2, 7.65),
('536365', '21730', 6, 4.25),
('536366', '22633', 6, 1.85),
('536366', '22632', 6, 1.85);

COMMIT;

SELECT o.InvoiceNo, o.InvoiceDate, o.CustomerID,
       COUNT(*) AS DetailRowCount,
       SUM(od.Quantity * od.UnitPrice) AS OrderTotalGBP
FROM orders AS o
JOIN order_details AS od ON od.InvoiceNo = o.InvoiceNo
GROUP BY o.InvoiceNo, o.InvoiceDate, o.CustomerID
ORDER BY o.InvoiceNo;
