-- null functions---
-- isnull and coalesce
-- usecases
--1 data aggregation
select
Score,
AVG(ISNULL(Score,0))  as avgscore
from Sales.Customers
--2 mathematical operations
select
FirstName,
LastName,
COALESCE(FirstName ,'')+(COALESCE(LastName,'')) fullname,
COALESCE(score,0)+10
from Sales.Customers

--3 handling joins
--- couldn't implement it now since my table have been populated. but will do id for parks_and_recration db.

--4 sorting data
select
CustomerID,
Score,
case when Score is null then 1 else 0 end flag
from Sales.Customers
order by case when Score is null then 1 else 0 end , Score


-- nullif
--usecase
-- 1 dividing by 0

select 
OrderID,
Sales/nullif(Quantity,0) sales
from Sales.Orders

-- is null and is not null
-- use case
-- 1 filter data

select
*
from Sales.Customers
where Score is not null

-- 2 anti joins
select
c.*,
o.orderId
from Sales.customers c
left join Sales.Orders o
on c.CustomerID = o.CustomerID
where o.CustomerID is null