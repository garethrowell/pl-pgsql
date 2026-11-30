
create table profiles_json(
     id serial primary key,
     emp_data jsonb
);

insert into profiles_json(emp_data)
     values('
     {"exp":10, "name":"foo",
      "past_exp":["Company1", "Company2", "Company3"],
      "languages":["English","French"]}
     '),
     ('
     {"exp":20, "name":"bar",
      "past_exp":["Company1", "Company2", "Company3",
                  "Company4", "Company5"],
      "languages":["English","Spanish","Hindi","Chinese"]}
     ');

create or replace function get_profiles_with_experience(
     exp int) -- greater than exp years experience
returns table(
     profile_id int,
     name text,
     experience int
)
as $$
begin
     return query
     select id as profile_id, emp_data ->> 'name' as name,
     (emp_data ->> 'exp')::int as experience
     from profiles_json
     where(emp_data ->> 'exp')::int > exp;
end;
$$ language plpgsql;

-- select for employee with more than 10 yrs exp

select * from get_profiles_with_experience(10);



