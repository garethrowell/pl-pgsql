
-- simple classifier with custom operator

-- set search_path to cust_opr, pg_catelog

create or replace function 
     cust_opr.classify_employee(integer, integer)
returns text as $$
begin
     if $1 >= $2 then
          return 'Senior';
     else
          return 'Junior';
     end if;
end;
$$ language plpgsql;

create operator @>(
     procedure = cust_opr.classify_employee,
     leftarg = integer,
     rightarg = integer
);

drop table if exists employees;

create table employees(
     employee_name varchar(100),
     age integer,
     salary numeric(10,2)
);

insert into employees(employee_name, age, salary)
     values
     ('John Smith', 35, 4000.00),
     ('Jane Doe', 45, 5500.00),
     ('Mike Johnson', 28, 3200.00),
     ('Sarah Thompson', 52, 6000.00),
     ('Robert Wilson', 31, 2500.00),
     ('Emily Brown', 39, 4800.00),
     ('David Lee', 42, 5200.00),
     ('Lisa Davis', 36, 3700.00);

-- test the operator

select employee_name, age@>40 as classification
     from employees
     order by 2;



