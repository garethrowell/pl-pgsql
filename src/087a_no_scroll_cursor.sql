
-- no scroll cursor cannot move backwards
-- use no scroll cursor for updates and deletes

do 
$$
declare
     v_cur no scroll cursor for 
          select * from scroll_test for update;
     v_val int;
begin 
     open v_cur;
     fetch next from v_cur into v_val;
     raise notice '1st value from v_cur is: %', v_val;

     move backward 1 in v_cur;
     -- this should throw error

end;
$$;


