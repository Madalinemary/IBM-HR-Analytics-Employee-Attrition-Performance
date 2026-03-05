use hr_db;
show tables;
describe HR_DATASET;

-- KPI SESSION-- 
select count(Employee_count) as Total_employee
from hr_dataset;

select	sum(Attrition_flag) as attrition_count
from hr_dataset;

select (avg(Attrition_flag)*100) as attrition_rate
from hr_dataset;

select avg(Monthly_Income) as avg_monthly_income
from hr_dataset;

SELECT 
    COUNT(Employee_Count) AS total_employees,
    SUM(Attrition_flag) AS total_attrition,
    COUNT(Employee_Count) - SUM(Attrition_flag) AS remaining_employees
FROM hr_dataset;

-- Analysis Queries--  
select Department,
sum(Employee_Count) as total_employee
from hr_dataset
group by Department
order by total_employee desc;

select Department,
sum(Attrition_flag)as total_Attrition
from hr_dataset
group by Department
order by total_Attrition desc;

select Gender,
sum(Attrition_flag)as total_Attrition
from hr_dataset
group by Gender
order by total_Attrition desc;

select Experience_Group,
sum(Attrition_flag)as total_Attrition
from hr_dataset
group by Experience_Group
order by total_Attrition desc;

select Job_Role,
sum(Attrition_flag),count(`Attrition`) as total_Attrition
from hr_dataset
group by Job_Role
order by total_Attrition desc;

select Age_Group,
sum(Attrition_flag) as total_Attrition
from hr_dataset
group by Age_Group
order by total_Attrition desc;

select Department,
avg(MOnthly_Income)as total_salary
from hr_dataset
group by Department
order by total_salary desc;

