CREATE OR REPLACE VIEW Related_products AS
SELECT DISTINCT k1.Product_ID AS Source_ID,
       p.Product_ID, p.Product_name, p.Product_description,
       ROUND(p.Original_price * (p.Discount) * (p.Tax), 2) AS Current_price
FROM Product_Keyword AS k1
JOIN Product_Keyword AS k2
  ON k2.Keyword = k1.Keyword
 AND k2.Product_ID <> k1.Product_ID
JOIN Product AS p ON p.Product_ID = k2.Product_ID;

SELECT * FROM Related_products
WHERE Source_ID = 12;
