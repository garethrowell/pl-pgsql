
--\d pg_cursors

-- for loop uses implicit cursors

do
$$
declare
     v_rec record;
     v_rec2 record;
begin
     for v_rec in (select * from many_rows_table) loop
          select name, creation_time from pg_cursors 
               into v_rec2;
          raise notice 'open cursor details %', v_rec2;
          if v_rec is not null then
               raise notice 'found record %', v_rec;
               exit;
          end if;
     end loop;
end;
$$;

