
-- testing for empty string
-- using a unary operator using ?

create or replace function isempty(text)
returns bool as
$$
begin
     return $1='';
end;
$$ language plpgsql;

create operator ?(function=isempty, rightarg=text);

-- test the operator

select ?'notempty';

select ?'';


