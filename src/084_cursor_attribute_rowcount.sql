
select count(1) from many_rows_table;

do
$$
declare
     v_cur cursor for select * from many_rows_table;
     v_rec many_rows_table%rowtype;
     num_rows int;
begin
     open v_cur;
     move forward all from v_cur;
     get diagnostics num_rows=row_count;

     raise notice 'number of rows fetched: %', num_rows;
     close v_cur;
end;
$$;


