-- Aggregate functions
--count
-- find total num of orders
select
COUNt(*) as totalorder
from Sales.Orders
-- find total of sales
select
sum(sales) totalSales
from Sales.Orders
-- find average of all orders
select
AVG(sales) as avergae
from Sales.Orders
-- find the heighest and lowser sales of all orders
select
max(sales) as heighest,
max(sales) as lowesr
from Sales.Orders
-- doing them all but grouping by customerid
select
CustomerID,
COUNt(*) as totalorder,
sum(sales) as totalsales,
AVG(sales) as avergae,
max(sales) as heighest,
max(sales) as lowesr
from Sales.Orders
group by CustomerID