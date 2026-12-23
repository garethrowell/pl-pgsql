
select * from pg_operator;
-- lists all the operators build-in to PostgreSQL

select oprname, oprleft::regtype, oprright::regtype
     from pg_operator
     where oprname='||'; 
-- whichever operator you want to explore

\do ||

-- using concat with strings

select 'add ' || ' strings';

select 1 || 2;

-- does not work 


