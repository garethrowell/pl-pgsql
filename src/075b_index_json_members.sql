
create index profile_data_name_idx2
     on profiles_json
     ( (emp_data ->> 'name') );

explain analyze select *
     from profiles_json
     where emp_data ->> 'name' = 'foo';


