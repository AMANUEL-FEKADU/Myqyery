select * from Sales.Orders
select * from Sales.Customers
select * from Sales.Products
select * from Sales.Employees

select 
o.OrderID,
c.FirstName,
p.Product,
o.Sales,
p.Price,
e.FirstName
from sales.Orders as o

inner join sales.Customers as c
on o.CustomerID=c.CustomerID
inner join sales.Products as p
on o.ProductID=p.ProductID
inner join sales.Employees as e
on o.SalesPersonID=e.EmployeeID


------orders stored in separated db. combiine with no duplicates


select
[OrderID]
,[ProductID]
,[CustomerID]
,[SalesPersonID]
,[OrderDate]
,[ShipDate]
,[OrderStatus]
,[ShipAddress]
,[BillAddress]
,[Quantity]
,[Sales]
,[CreationTime]
FROM sales.Orders

  union

  select
      [OrderID]
     ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
  FROM sales.OrdersArchive
 