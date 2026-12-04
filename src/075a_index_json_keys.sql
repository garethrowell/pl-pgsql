
create index profile_data_idx
     on profiles_json
     using gin(emp_data);

set enable_seqscan to off;
-- less data in table

explain analyze select * from profiles_json
     where emp_data ? 'visa_usa';


