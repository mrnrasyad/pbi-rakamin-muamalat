CREATE TABLE sales.master_table AS
SELECT
  o.Date AS order_date,
  pc.CategoryName AS category_name,
  p.ProdName AS product_name,
  p.Price AS product_price,
  o.Quantity AS order_qty,
  ROUND(p.Price * o.Quantity, 2) AS total_sales,
  SPLIT(c.CustomerEmail, '#')[OFFSET(0)] AS cust_email,
  c.CustomerCity AS cust_city
FROM sales.orders AS o
JOIN sales.customers AS c ON o.CustomerID = c.CustomerID
JOIN sales.products AS p ON o.ProdNumber = p.ProdNumber
JOIN sales.product_category AS pc ON p.Category = pc.CategoryID
ORDER BY order_date, o.OrderID;
