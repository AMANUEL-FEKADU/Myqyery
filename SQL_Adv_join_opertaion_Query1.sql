--left anti join 

select
*
 from customers as c
 left join orders as o
 on c.id=o.customer_id
 where o.customer_id is null


 -- right anti join
 select*
 
 from customers as c
 right join orders as o
 on c.id=o.customer_id
 where c.id is null
 

 -- the abouve but with left joiin
  select*
 
 from orders as o
 left join customers as c
 on c.id=o.customer_id
 where c.id is null