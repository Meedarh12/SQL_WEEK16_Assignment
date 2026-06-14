use KCC;

 --QUERY 1: Select the top five records in Product Table
 SELECT TOP (5) *
 FROM Product

 /*QUERY 2*/
 SELECT  CustomerName, OrderTotal, COUNT(orderTotal) AS Num_Order
 FROM Customers C
 JOIN Orders O
 ON C.CustomerID = O.CustomerID
 WHERE State IN ('WA', 'NY', 'UT') OR OrderDate >= DATEADD(Month, -1, getdate())
 GROUP BY CustomerName, OrderTotal
