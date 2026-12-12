do
$$
declare
     v_cur cursor for select * from many_rows_table;
     row_data many_rows_table%rowtype;
     cursor_open boolean := false;
begin
     if not cursor_open then
          open v_cur;
          cursor_open := true;
     end if;
  
     raise notice 'status of cursor: %',
     case when cursor_open = 't' 
          then 'open'
     else 'close' end;

     fetch v_cur into row_data;

     if cursor_open then
          close v_cur;
          raise notice 'cursor is closed';
          cursor_open := false;
     end if;

     raise notice 'status of cursor: %',
          case when cursor_open = 't'
               then 'open'
          else 'close' end;
end;
$$;

