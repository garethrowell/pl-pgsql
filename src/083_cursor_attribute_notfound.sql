
create table no_rows_table(id int);

do
$$
declare
     v_cur cursor for select * from no_rows_table;
     v_rec no_rows_table%rowtype;
begin
     open v_cur;
     fetch v_cur into v_rec;
     if not found then
          raise notice 'no records found';
     else
          raise notice 'row found';
     end if;
     close v_cur;
end;
$$;
