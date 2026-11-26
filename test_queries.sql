
-- 1: Assume USPS package 123456 was destroyed. 

-- 1a. Find customer contact information
SELECT c.name, c.phone, c.address 
FROM CUSTOMER c
JOIN SALE_ORDER so ON c.c_id = so.c_id
JOIN SHIPMENT sh ON so.order_id = sh.order_id
WHERE sh.tracking_no = '123456';

-- 1b. Find the contents of the shipment
SELECT oi.UPC, p.name, oi.qty, oi.unit_price
FROM ORDER_ITEM oi
JOIN PRODUCT p ON oi.UPC = p.UPC
JOIN SALE_ORDER so ON oi.order_id = so.order_id
JOIN SHIPMENT sh ON so.order_id = sh.order_id
WHERE sh.tracking_no = '123456';

-- 1c. Create a replacement order and shipment
INSERT INTO SALE_ORDER (order_id, c_id, order_date, order_type, total_amount)
SELECT 1004, c_id, CURRENT_TIMESTAMP, order_type, total_amount
FROM SALE_ORDER so JOIN SHIPMENT sh ON so.order_id = sh.order_id
WHERE sh.tracking_no = '123456';

INSERT INTO ORDER_ITEM (order_id, UPC, qty, unit_price)
SELECT 1004, oi.UPC, oi.qty, oi.unit_price
FROM ORDER_ITEM oi JOIN SHIPMENT sh ON oi.order_id = sh.order_id
WHERE sh.tracking_no = '123456';

INSERT INTO SHIPMENT (order_id, tracking_no, carrier, promised_date)
VALUES (1004, 'REP-123456', 'USPS', DATE_ADD(CURRENT_DATE, INTERVAL 3 DAY));



-- 2: Find the customer who has bought the most (by price) in the past year

SELECT c.c_id, c.name, SUM(oi.qty * oi.unit_price) AS total_spend
FROM CUSTOMER c
JOIN SALE_ORDER so ON c.c_id = so.c_id
JOIN ORDER_ITEM oi ON so.order_id = oi.order_id
WHERE so.order_date >= DATE_SUB(CURRENT_DATE, INTERVAL 1 YEAR)
GROUP BY c.c_id, c.name
ORDER BY total_spend DESC
LIMIT 1;



-- 3: Find the top 2 products by dollar-amount sold in the past year

SELECT p.UPC, p.name, SUM(oi.qty * oi.unit_price) AS total_revenue
FROM PRODUCT p
JOIN ORDER_ITEM oi ON p.UPC = oi.UPC
JOIN SALE_ORDER so ON oi.order_id = so.order_id
WHERE so.order_date >= DATE_SUB(CURRENT_DATE, INTERVAL 1 YEAR)
GROUP BY p.UPC, p.name
ORDER BY total_revenue DESC
LIMIT 2;



-- 4: Find the top 2 products by unit sales in the past year

SELECT p.UPC, p.name, SUM(oi.qty) AS total_units_sold
FROM PRODUCT p
JOIN ORDER_ITEM oi ON p.UPC = oi.UPC
JOIN SALE_ORDER so ON oi.order_id = so.order_id
WHERE so.order_date >= DATE_SUB(CURRENT_DATE, INTERVAL 1 YEAR)
GROUP BY p.UPC, p.name
ORDER BY total_units_sold DESC
LIMIT 2;



-- 5: Find those products that are out-of-stock at every store in California

SELECT p.UPC, p.name
FROM PRODUCT p
JOIN STORE_STOCK ss ON p.UPC = ss.UPC
JOIN STORE s ON ss.s_id = s.s_id
WHERE s.state = 'California'
GROUP BY p.UPC, p.name
HAVING SUM(ss.qty_on_hand) = 0;



-- 6: Find those packages that were not delivered within the promised time

SELECT tracking_no, carrier, promised_date, actual_date
FROM SHIPMENT
WHERE actual_date > promised_date 
   OR (actual_date IS NULL AND CURRENT_DATE > promised_date);



-- 7: Generate the bill for each customer for the past month 

SELECT c.account_no, c.name, so.order_id, so.order_date, SUM(oi.qty * oi.unit_price) as invoice_total
FROM CUSTOMER c
JOIN SALE_ORDER so ON c.c_id = so.c_id
JOIN ORDER_ITEM oi ON so.order_id = oi.order_id
WHERE c.account_no IS NOT NULL 
  AND MONTH(so.order_date) = 10 
  AND YEAR(so.order_date) = 2026
GROUP BY c.account_no, c.name, so.order_id, so.order_date;