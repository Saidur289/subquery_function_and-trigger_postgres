create table employees (
  id serial primary key,
  name varchar(50),
  department varchar(50),
  salary int
)
INSERT INTO
  employees (name, department, salary)
VALUES
  ('Saidur Rahman', 'IT', 60000),
  ('Arif Hossain', 'HR', 45000),
  ('Nusrat Jahan', 'Finance', 55000),
  ('Mehedi Hasan', 'IT', 65000),
  ('Tanvir Ahmed', 'Marketing', 48000),
  ('Rima Akter', 'HR', 42000),
  ('Rakib Islam', 'Sales', 50000),
  ('Sadia Khan', 'Finance', 58000),
  ('Imran Mahmud', 'IT', 70000),
  ('Farhana Noor', 'Marketing', 47000);

-- find the highest salary and who with name 
select
  name,
  department,
  salary
from
  employees
where
  salary = (
    select
      max(salary)
    from
      employees
  )
select
  *
from
  employees
where
  salary = (
    select
      max(salary)
    from
      employees
  )
  -- find employ who earn more than avg salary 
select
  *
from
  employees
where
  salary > (
    select
      avg(salary) as avg_salary
    from
      employees
  )
  -- find employee with highest in hr department  salary  
select
  *
from
  employees
where
  department = 'HR'
order by
  salary desc
limit
  1
select
  *
from
  employees
where
  salary = (
    select
      max(salary)
    from
      employees
    where
      department = 'HR'
  )
select
  max(salary)
from
  employees
where
  department = 'HR'
select
  count(*)
from
  employees
  -- postgres function example 
create function emp_count () returns int language sql as $$

select count(*) from employees

  
  $$
select
  emp_count ()
create function delete_emp (emp_id int) returns void language sql as $$
delete from employees where id = emp_id
$$
select
  delete_emp (10)

  --procedor 
create procedure delete_emp_byId (emp_id int) language plpgsql as $$
begin
delete from employees where id = emp_id;
  end;
$$
call delete_emp_byId (9)
create procedure increase_low_salary (department_name varchar(50)) language plpgsql as $$
declare
  avg_salary int;
begin
  
select avg(salary) into avg_salary from employees where department = department_name;
update employees set salary = salary * 1.1
  where department = department_name and salary < avg_salary ;
  end;
  $$

select avg(salary) from employees
call increase_low_salary('HR')

-- create trigger example 
-- crate table for store delete data 
create table employees_logs(
  id serial primary key,
  emp_name varchar(100),
  action varchar(50),
  action_time timestamp default now()
)
create trigger save_employees_logs
after delete
on employees
for each row
execute function logs_employess_deletetion();

create function logs_employess_deletetion()
returns trigger
language plpgsql
as
$$
begin
insert into employees_logs (emp_name, action) values (old.name, 'delete');
return old;
end;
$$ language plpgsql;
select delete_emp(1)
select * from employees_logs

-- indexing 