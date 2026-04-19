-- no join
select * from customers;

select * from orders;

-- inner join

select 
c.id,
c.first_name,
o.order_id,
o.sales
from customers as c
inner join orders as o
on c.id=o.customer_id

--left join

select
c.id,
c.first_name,
c.country,
c.score,
o.order_id
from customers as c
left join orders as o
on c.id=o.customer_id


--right join

select	
c.id,
c.first_name,

o.order_id,
o.sales

from customers as c
right join orders as o
on c.id=o.customer_id

-- doing the above but with left join

select
c.id,
c.first_name,
o.order_id,
o.sales

 from orders as o
 left join customers as c
 on o.customer_id=c.id

 --full join

 select
 c.id,
 c.first_name,
 o.order_id,
 o.sales
 from customers as c
 full join orders as o
 on c.id=o.customer_id