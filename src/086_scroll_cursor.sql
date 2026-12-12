
-- use for random access of results
-- use for read-only operations

-- note: this version was from Gemini
-- text version appears to mix plpgsql with pure
-- sql and the cursor goes out of scope
-- at the end of the plpgsql block

create table scroll_test(t int);

insert into scroll_test values(generate_series(1, 10));

/* text version...

begin work;

do
$$
declare
     v_cur scroll cursor for select * from scroll_test;
begin
     open v_cur;
end;
$$;


fetch next from v_cur;
     -- the above throws the error v_cur out of scope.
     -- this continues for the following lines of code
fetch next from v_cur;
move backward 1 in v_cur;
move backward 1 in v_cur;
fetch next from v_cur;

 -- Gemini version follows ----

*/

do 
$$
declare
     v_cur scroll cursor for select * from scroll_test;
     v_val int;
begin
     open v_cur;

     fetch next from v_cur into v_val;
     raise notice 'first fetch: %', v_val;

     fetch next from v_cur into v_val;
     raise notice 'second fetch: %', v_val;

     move backward 1 in v_cur;
     move backward 1 in v_cur;

     fetch next from v_cur into v_val;
     raise notice 'after two moves back: %', v_val;

     close v_cur;

end;
$$;


