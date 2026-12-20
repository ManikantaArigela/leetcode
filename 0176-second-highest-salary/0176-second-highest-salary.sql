# Write your MySQL query statement below
select max(salary) as SecondHighestSalary
from Employee
Where salary < (select Max(salary) from Employee);