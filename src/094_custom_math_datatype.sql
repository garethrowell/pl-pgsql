
drop type if exists multi_number;

create type multi_number as (
     first_part double precision,
     last_part double precision
);

create function numbers_add(multi_number, multi_number)
returns multi_number as $$
begin
     return row($1.first_part + $2.first_part,
          $1.last_part + $2.last_part)::multi_number;
end;
$$ language plpgsql
immutable;

create operator + (
     leftarg = multi_number,
     rightarg = multi_number,
     procedure = numbers_add
);

-- test the operator

select (1, 5)::multi_number + (5, 10)::multi_number;


