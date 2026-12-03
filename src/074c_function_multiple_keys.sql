
insert into profiles_json values
     (5,'{"name":"Bob", "past_exp":["Company1"],
     "exp":4, "languages":["English", "Japanese",
     {"special":["braille","some_other_special_language"]} ],
     "visa_us":true, "visa_uk":true,
     "aws_certified":true}'::jsonb);

create or replace function get_profiles_with_multi_keys
     (keys anyarray)
returns table(
     profile_id int,
     name text
)
as $$
begin
     return query
     select id, emp_data ->> 'name' as name
     from profiles_json
     where emp_data ?| keys;
end;
$$ language plpgsql;

select * from get_profiles_with_multi_keys(
     array['visa_us', 'visa_uk']);



