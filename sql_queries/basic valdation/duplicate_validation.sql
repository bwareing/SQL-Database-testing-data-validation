/************************************************************
*Checking  for duplicate email and id in customer new table 
**************************************************************/
select 'Duplicate email' as test_name,
   case when(select count(*)
        from (
         select lower(email) 
         from customer_new
         where email is not null
         group by lower(email)
         having count(*) > 1
        )duplicate
        ) > 0
        then 'fail'
        else 'pass'
        end as duplicate_email;

union all 

select 'duplicate id' as test_name,
case 
    when (select count(*) 
    from (
    select customer_id 
    from customer_new
    group by customer_id
    having count(*) > 1
)duplicates
) > 0
then 'fail'
else 'pass'
end as duplicate_id;
/******************************************************************
*Checking for order id in order id
*******************************************************************/
select 'duplicate id in orders' as test_name,
case 
    when (select count(*) 
    from (
    select order_id 
    from orders
    group by order_id
    having count(*) > 1
)duplicates
) > 0
then 'fail'
else 'pass'
end as duplicate_id_orders;
