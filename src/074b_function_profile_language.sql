
-- using same table and data
-- from previous example

create or replace function get_profiles_with_language(
     lang varchar)
returns table (
     profile_id int,
     name text
)
as $$
begin
     return query
     select id as profile_id, emp_data ->> 'name' as name
     from profiles_json
     where emp_data -> 'languages' ? lang;
end;
$$ language plpgsql;

select * from get_profiles_with_language('Spanish');


