
DROP VIEW IF EXISTS CustomerSales;
DROP TABLE IF EXISTS Sales;

-- 1. TẠO BẢNG SALES

CREATE TABLE Sales
(
    sale_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    sale_date DATE NOT NULL,
    amount NUMERIC(12,2) NOT NULL
);

-- DỮ LIỆU MẪU

INSERT INTO Sales(customer_id, product_id, sale_date, amount)
VALUES
    (1, 101, '2025-01-10', 500),
    (1, 102, '2025-01-15', 800),
    (2, 103, '2025-02-01', 300),
    (2, 104, '2025-02-05', 400),
    (3, 105, '2025-03-01', 1500),
    (3, 106, '2025-03-10', 700);

-- TẠO VIEW TỔNG HỢP DOANH THU KHÁCH HÀNG

CREATE VIEW CustomerSales AS
SELECT
    customer_id,
    SUM(amount) AS total_amount
FROM Sales
GROUP BY customer_id;

-- XEM TOÀN BỘ DỮ LIỆU VIEW

SELECT
    customer_id,
    total_amount
FROM CustomerSales;

-- KHÁCH HÀNG MUA NHIỀU HƠN 1000

SELECT
    customer_id,
    total_amount
FROM CustomerSales
WHERE total_amount > 1000;

-- UPDATE QUA VIEW

UPDATE CustomerSales
SET total_amount = 2000
WHERE customer_id = 1;


--  kiem tra ket qua

SELECT *
FROM CustomerSales;