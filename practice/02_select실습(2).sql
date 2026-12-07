-- # Q1

select EMP_ID, EMP_NAME, PHONE, HIRE_DATE, ENT_YN
from employee
where PHONE LIKE '%2'
order by HIRE_DATE desc
limit 3;


-- # Q2
select A.EMP_NAME, B.JOB_NAME, A.SALARY, A.EMP_NO, A.EMAIL, A.HIRE_DATE
from employee as A
join job as B
  on A.JOB_CODE = B.JOB_CODE
where A.JOB_CODE = 'J6'
order by SALARY desc;



