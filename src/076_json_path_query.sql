
select jsonb_path_query
     (emp_data, '$.languages.special')
     from profiles_json;



