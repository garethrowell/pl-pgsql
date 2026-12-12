
-- retains cursor pointer and data 
-- after transaction is closed
-- use named functions (here, they used
-- dynamic SQL instead

do
$$
begin
     execute 'declare cur cursor with hold
          for select * from scroll_test;';
end;
$$;

fetch next from cur;

fetch next from cur;


