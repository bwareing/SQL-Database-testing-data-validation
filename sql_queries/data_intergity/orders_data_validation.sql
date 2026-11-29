/**********************************************************
*Makeing sure orders have a vaild customer Id tied to them
**********************************************************/
select 'Orphan orders' as test_name,
    case when (
        select count(*)
        from(
            select o.customer_id
            from customer_new c_new
            right join orders o
            on c_new.customer_id = o.customer_id
            where c_new.customer_id is null
        )duplicate
    ) > 0
then 'Fail'
else 'Pass'
end as Orphan_orders;
/*****************************************************
*Making sure orders don't have a neagtive number
******************************************************/
select 'orders neagtive' as test_name,
    case when (
        select count(*)
        from(
            select order_amount
            from orders
            where order_amount < 0
        )neagtive
    ) > 0
then 'Fail'
else 'Pass'
end as order_neagtive_amount;
