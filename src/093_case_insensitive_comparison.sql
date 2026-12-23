
-- create custom operator to execute function
-- to make data test not case sensitive

-- drop table if exists public.case_test_opr;
-- drop schema if exists cust_opr;

create schema cust_opr;
grant usage on schema cust_opr to public;

-- create function to define functionality

create or replace function 
     cust_opr.case_ins_cmp(text, text)
returns boolean as $$
begin
     return lower($1)operator(pg_catalog.=)lower($2);
end;
$$ language plpgsql
immutable;

grant execute on function 
     cust_opr.case_ins_cmp(text, text) to public;

create operator cust_opr.=(
     leftarg=text,
     rightarg=text,
     procedure=cust_opr.case_ins_cmp);

create table public.case_test_opr(
     id serial primary key,
     first_name text not null,
     last_name text not null,
     email text not null
);

insert into public.case_test_opr(first_name, last_name, email)
     values
     ('foo', 'bar', 'foo.bar@example.com'),
     ('foo', 'BAR', 'foo.BAR@EXAMPLE.COM'),
     ('foo', 'BaR', 'foo.BaR@EXAMPLE.COM');

select * from public.case_test_opr 
     where last_name = 'bar';

-- should only return first record 

set search_path to cust_opr, pg_catalog;

select * from cust_opr.case_test_opr 
     where last_name = 'bar';

-- should return all three records


