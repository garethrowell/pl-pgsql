
-- returns true if last operation
-- on the cursor returned a row

do
$$
declare
     v_cur cursor for select * from many_rows_table;
     v_rec many_rows_table%rowtype;
begin
     open v_cur;
     fetch v_cur into v_rec;
     if found then
          raise notice 'row found';
     else
          raise notice 'no rows found';
     end if;
     close v_cur;
end;
$$;

