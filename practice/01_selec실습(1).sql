-- Q1
-- 상위 카테고리 코드가 null이 아닌 카테고리의 카테고리 코드와 카테고리명을 출력하세요. 
-- 단, 카테고리명을 기준으로 내림차순 정렬하여 출력하세요.
select category_code, category_name
from tbl_category
where ref_category_code is not Null
order by category_name desc;



-- Q2.
-- 메뉴명에 '밥'이 포함되고, 가격이 20,000원 이상 30,000원 이하인 메뉴의 
-- 메뉴명과 가격을 출력하세요.
select menu_name, menu_price
from tbl_menu
WHERE menu_price BETWEEN 20000 AND 30000
  AND menu_name LIKE '%밥%';


-- Q3.
-- 가격이 10,000원 미만이거나, 메뉴명에 김치가 포함되는 메뉴의 모든 컬럼을 출력하세요.
-- 단, 가격을 기준으로 오름차순 정렬하고, 추가로 메뉴명을 기준으로 내림차순 정렬하여 출력하세요.
select menu_name
from tbl_menu
where menu_price < 10000
  OR menu_name LIKE '김치'
order by menu_name desc;


-- Q4.
-- Q1에서 출력한 카테고리명 결과를 참고하여, 
-- 카테고리가 기타, 쥬스, 커피에 해당하지 않는 메뉴 중 메뉴 가격이 13,000원인 메뉴의 모든 컬럼을 출력하세요.
-- 단, 주문이 불가능한 상품은 출력하지 않습니다.
select A.*
from tbl_menu as A 
join tbl_category as B
  ON A.category_code = B.category_code
where B.category_code not in (8,9,10)
  AND A.menu_price = 13000
  AND A.orderable_status = "Y";



--  Q5
select EMP_ID, EMP_NAME, DEPT_CODE
from employee
where DEPT_CODE is NULL
order by EMP_ID desc;
--  Q6
select EMP_ID, EMP_NAME, SALARY
from employee
where EMP_NAME LIKE "전%"
  AND SALARY >=2000000 
  AND SALARY <=4000000
order by EMP_ID desc; 
--  Q7
select EMP_ID, EMP_NAME, DEPT_CODE, SALARY
from employee
where SALARY <= 2000000 OR DEPT_CODE = "D8"
order by 
  SALARY asc,
  EMP_ID desc;
--  Q8
select EMP_ID, EMP_NAME, DEPT_CODE, SALARY
from employee
where DEPT_CODE is not Null
  AND ENT_YN = "N"
  AND SALARY BETWEEN 2400000 AND 4000000
  AND DEPT_CODE not in ('D1', 'D5','D6')
order by EMP_ID asc;

--  Q9
select EMP_ID, EMP_NAME, DEPT_CODE, BONUS
from employee
where DEPT_CODE in ('D5', 'D8')
  AND BONUS IS NOT NULL
order by
  BONUS desc,
  EMP_ID asc;

--  Q1
select EMP_ID, EMP_NAME, PHONE, HIRE_DATE, ENT_YN
from employee
where ENT_YN = 'N'
  AND PHONE LIKE "%2"
order by HIRE_DATE desc
limit 3;

--  Q2
select A.EMP_NAME, B.JOB_NAME, A.SALARY, A.EMP_ID, A.EMAIL, A.HIRE_DATE
from employee as A
join job as B
on A.JOB_CODE = B.JOB_CODE
where B.JOB_NAME = '대리'
  AND A.ENT_YN = 'N'
order by A.SALARY desc;
