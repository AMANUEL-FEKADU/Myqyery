-- case statment use case
-- 1 data transformation
 -- a catagorize data

 select
 catagory,
 sum(Sales) as total

 from(select 
 OrderID,
 Sales,
 case
		when Sales > 50 then'high'
		when Sales > 20 and Sales <=50 then 'medium'
		when Sales<=20 then 'low'
 end catagory

 from Sales.Orders)t
 group by catagory
 order by total desc
 --2 mapping values
 select 
 EmployeeID,
 FirstName,
 LastName,
 case
	when Gender='M' then 'Male'
	when Gender='F' then 'Female'
end as gender
 from sales.Employees
 ------ 
 select 
 *,
 case
	when Country='Germany' then 'Ger'
	when Country='Ethiopia' then 'Eth'
	else 'USA'
end countryAbv
 from sales.Customers
 -- or
 select 
 *,
  case Country
	when 'Germany' then 'Ger'
	when 'Ethiopia' then 'Eth'
	else 'USA'
end countryAbv
 from sales.Customers
 -- handle nulls
select 
 CustomerID,
 FirstName,
 avg(
 case 
	when Score is null then 0
	else Score
end ) over () averageCUst
 from sales.Customers

 -- conditional aggregaiton
 -- count how many times a customer made an order with sales greater than 30
 select 
 CustomerID,
 
 sum(case
	when Sales>30 then 1
	else 0
end) as totalorderpercustomergreat30,
count(*) totalorder
 from sales.Orders
 group by CustomerID





