

-- custom operator + that works lke ||
-- create a public schema so anyone can use it

create schema cust_opr;

grant usage on schema cust_opr to public;

create or replace function 
     cust_opr.add_strings(varchar, varchar)
returns varchar as $$
begin
     return $1||$2;
end;
$$ language plpgsql
immutable;

grant execute on function 
     cust_opr.add_strings(varchar, varchar)
     to public;

create operator cust_opr.+(
     leftarg=varchar,
     rightarg=varchar,
     procedure=cust_opr.add_strings);

set search_path to cust_opr, pg_catalog;

select 'con'+'cat';


