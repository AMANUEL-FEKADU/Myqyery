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

	