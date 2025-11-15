create table ss9_lt4.sales (
    sale_id serial primary key ,
    customer_id int,
    product_id int,
    sale_date date,
    amount numeric
);

--1
create or replace view vw_customer_sale as
    select customer_id, sum(amount) as total_amount
    from ss9_lt4.sales
    where amount > 0
    group by customer_id;

--2
select * from vw_customer_sale where total_amount > 1000;

--3
--KHÔNG CẬP NHẬT QUA VIEW