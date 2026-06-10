     ----------- number  function----------

     select 3.156,
     round(3.156,2) rounded,
     abs(-10) as absolutevalue
     ;

     ------- date & time function------
select
OrderId,OrderDate,ShipDate,CreationTime from sales.Orders;


-- 3 source of date
select
CreationTime fromtable,
'2025-08-12' hardcoded,
GETDATE() withgetdatefunction
from sales.Orders;

--- functions
-- a- part extraction
 select
 OrderID,
 CreationTime,
 year(creationTime) as years,
 MONTH(CreationTime) mon,
 DAY(CreationTime) dayy
 from Sales.Orders;


 select
 CreationTime,
 DATEPART(quarter,CreationTime) quart_dp,
 DATEPART(WEEKDAY,CreationTime) weekday_dp,
 DATEPART(week,CreationTime) week_dp,
 DATEPART(hour,CreationTime) hour_dp
 from Sales.Orders;

 select
 CreationTime,
 DATENAME(month,CreationTime) monthNames,
  DATENAME(weekday,CreationTime) weekdayNames,
 DATENAME(year,CreationTime) yearNames
 from Sales.Orders



 select
 CreationTime,
  DATETRUNC(year,CreationTime) yearDatetrunc,
 DATETRUNC(day,CreationTime) dayDatetrunc,
 DATETRUNC(MINUTE,CreationTime) minutesDatetrunc
 from Sales.Orders


 -- use case fr datetrunc in data analysis
-- to calculate how many transaction in that month,year or day

select 
DATETRUNC(year,CreationTime),
count(*)
from Sales.Orders
group by DATETRUNC(year,CreationTime)
-- shows how many creations in that year


select
CreationTime,
EOMONTH(CreationTime)
from Sales.Orders;


-- how many orders were placed each year

select
DATETRUNC(year,OrderDate) as years,
count(*)
from Sales.Orders
group by DATETRUNC(year,OrderDate)

-- how many orders were placed each month
select
Datename(month,DATETRUNC(MONTH,OrderDate)) as months,
count(*)
from Sales.Orders
group by DATETRUNC(MONTH,OrderDate)

-- filterig
-- all orders placed in february

select *   from Sales.Orders
where Datename(month,DATETRUNC(MONTH,OrderDate))='february'

-- or 
select * from sales.Orders 
where month(orderDate)=2

--filtering by int is daster than string
-- use datepart instead of datename