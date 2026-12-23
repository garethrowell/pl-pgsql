

-- difference between two dates is an integer

select (now()::date - (now() - '2 days'::interval)::date);

-- the following also returns an integer

select pg_typeof((now()::date - (now() - '2 days'::interval)::date));

-- constrast the following with above
-- below returns an interval type

select now() - (now() - '2 days'::interval);

select pg_typeof(now() - (now() - '2 days'::interval));

-- if we always want to return integer (and not interval)
-- we can convert everything to date then find difference

set search_path to cust_opr, pg_catelog;

create or replace function cust_opr.date_diff_days(
     timestamp with time zone, timestamp with time zone)
returns integer as $$
begin
     return $1::date = $2::date;
end;
$$ language plpgsql;

create operator cust_opr.-(
     procedure=date_diff_days,
     leftarg=timestamp with time zone,
     rightarg=timestamp with time zone
);

-- test custom operator


select (now()::date - (now() - '2 days'::interval));

select pg_typeof(now()::date - (now() - '2 days'::interval));


select now() - (now() - '2 days'::interval);

select pg_typeof(now() - (now() - '2 days'::interval));


