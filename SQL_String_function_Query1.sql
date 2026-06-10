            ------ STRING FUNCTION------
			------- 1, Manipulation
	
	--- a,concat

	select
		concat(first_name,' ',Country) as person_and_country
	from Customers

	-- b,upper and lower

	select
	upper(first_name) as uppercase,
	lower(first_name) as lowercase
	from Customers


	---c, trim
	--to chaeck for names with trailing or leading spaces then trim and check length
	select
	first_name as first_namebeforetrim,
	len(first_name) as lenbeforetrim,
	len(trim(first_name )) as lenafter
	from Customers
	where first_name != trim(first_name)

--  or check and evaluate
select first_name,
len(first_name) as fulllen,
len(trim(first_name)) as lenTrimmed
from customers

-- replace

select '123-456-7890',

replace('123-456-7890','-','/');

select 'replace.txt' oldFileName,

replace('replace.txt','.txt','.csv') newFileName;

--  2calculation

select 
first_name,
len(first_name)
from customers;

-- 3 string extraction
-- left,right and substring
select
left(trim(first_name),2),
trim(right(first_name,2))
from customers;


-- customers first names after the first character

select
SUBSTRING(trim(first_name),2,len(first_name))
from customers



	