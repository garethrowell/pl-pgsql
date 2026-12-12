-- cursors are fast!

create table many_rows_table(t int);

insert into many_rows_table
     values
     (generate_series(1,10000000));

\timing

\pset pager off

select * from many_rows_table;

do
$$
declare
     v_rec record;
begin
     for v_rec in (select * from many_rows_table) loop
          if v_rec is not null then
               raise notice 'Found record %', v_rec;
               exit;
          end if;
     end loop;
end;
$$;


