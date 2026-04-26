SELECT p.product_id, p.product_name, p.price, p.stock
FROM Product p
JOIN Category c ON p.category_id = c.category_id
WHERE c.category_name = 'Nước giải khát'
  AND p.price BETWEEN 10000 AND 50000
  AND p.stock > 0;

SELECT *
FROM Customer
WHERE full_name LIKE 'Nguyễn%'
   OR address LIKE '%Hà Nội%';

SELECT o.order_id,
       o.order_date,
       o.status,
       c.full_name AS customer_name
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;

SELECT c.full_name,
       o.order_date,
       p.product_name,
       od.quantity,
       od.unit_price
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id
JOIN Order_Detail od ON o.order_id = od.order_id
JOIN Product p ON od.product_id = p.product_id
WHERE o.order_id = ?;

SELECT *
FROM Customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM Orders o
    WHERE o.customer_id = c.customer_id
);