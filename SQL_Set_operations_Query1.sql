--union
select 
e.FirstName,
e.LastName

from sales.Employees as e

union 

select

c.FirstName,
c.LastName
from sales.Customers as c




--union all

select 

e.FirstName,
e.LastName
from sales.Employees as e

union all

select

c.FirstName,
c.LastName
from sales.Customers as c


--except

select 

e.FirstName,
e.LastName
from sales.Employees as e

except

select

c.FirstName,
c.LastName
from sales.Customers as c

--intersect

select 

e.FirstName,
e.LastName
from sales.Employees as e

intersect

select

c.FirstName,
c.LastName
from sales.Customers as c

