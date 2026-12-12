
-- reference cursors allow you to pass cursor
-- pointers between functions as input arguments

create or replace function test_refcursor(rf refcursor)
returns void
as
$$
declare
     v_rec record;
begin 
     loop
          fetch rf into v_rec;
          raise notice 'record %', v_rec;
          exit when found;
     end loop;
end;
$$ language plpgsql;

do
$$
declare
     v_cur refcursor;
begin
     open v_cur for select * from scroll_test;
     perform test_refcursor(v_cur);
end;
$$;

