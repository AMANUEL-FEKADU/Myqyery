
-- window functions
--find total sales accros all orders
select 
sum(Sales)
from sales.orders

--find total sales  for each product
select 
ProductID,
sum(Sales)
from Sales.Orders
group by ProductID

--find total sales  for each product additionally provide orderId,orderDate
-- here we use window funcitons
-- wrting over() tells sql it's window function
select 
ProductID,
OrderID,
OrderDate,
sum(Sales) over(partition by ProductId) as totalperproduct
from Sales.Orders

--over clause
-- 1 partion by clause

--find total sales  for each product additionally provide orderId,orderDate
select  
OrderID,
OrderDate,
ProductID,
sum(Sales) over(partition by ProductId) totalperorder
from sales.Orders

--find total sales  accross all orders
--find total sales  for each product additionally provide orderId,orderDate

select  
OrderID,
OrderDate,
ProductID,
Sales,
sum(Sales) over() totalallorders,
sum(Sales) over(partition by ProductId) totalperorder
from sales.Orders

-- find total sales for each combination of product and order status
--find total sales  accross all orders
--find total sales  for each product additionally provide orderId,orderDate

select  
OrderID,
OrderDate,
ProductID,
Sales,
OrderStatus,
sum(Sales) over(partition by ProductId,OrderStatus) totalperstatus,
sum(Sales) over() totalallorders,
sum(Sales) over(partition by ProductId) totalperorder
from sales.Orders

-- 2 order by
-- rank each order based on their sales from heighest to lowset

select
ProductID,
OrderID,
Sales,
RANK() over(order by sales desc)
from Sales.Orders


-- 3 frame clause
select
OrderID,
OrderDate,
OrderStatus
Sales,
sum(sales) over(partition by orderstatus order by orderdate rows between current row and 2 following) curplustwofollo
from Sales.Orders