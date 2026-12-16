# Write your MySQL query statement below
with RankedSalaries as (
    select 
        d.name as Department,
        e.name as Employee,
        e.salary as Salary,
        DENSE_RANK() over (PARTITION BY  e.departmentId order by e.salary desc ) as rnk
        from Employee e
        join Department d on e.departmentId = d.id)
        select Department , Employee, Salary
        from RankedSalaries
        where rnk <= 3 ;
