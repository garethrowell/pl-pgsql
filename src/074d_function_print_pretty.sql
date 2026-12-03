
create or replace function get_profiles_formatted_json
     (profile_id int)
returns table (v_emp_data text)
as $$
begin
     return query
     select jsonb_pretty(emp_data)
     from profiles_json
     where id = profile_id;
end;
$$ language plpgsql;

select * from get_profiles_formatted_json(5);




