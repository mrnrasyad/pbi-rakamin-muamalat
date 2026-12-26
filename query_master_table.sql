SELECT
  o.Date AS order_date,
  pc.CategoryName AS category_name,
  p.ProdName AS product_name,
  p.Price AS product_price,
  o.Quantity AS order_qty,
  (o.Quantity * p.Price) AS total_sales,
  c.CustomerEmail AS cust_email,
  c.CustomerCity AS cust_city
FROM `rakamin-dataset.bank_muamalat_data.Orders` o
JOIN `rakamin-dataset.bank_muamalat_data.Customer` c
  ON o.CustomerID = c.CustomerID
JOIN `rakamin-dataset.bank_muamalat_data.Products` p
  ON o.ProdNumber = p.ProdNumber
JOIN `rakamin-dataset.bank_muamalat_data.ProductCategory` pc
  ON p.Category = pc.CategoryID
ORDER BY o.Date ASC
