-- 07_dql_select_07(set,서브쿼리).sql

-- ### SET OPERATORS(집합 연산)
-- # - 두 개 이상의 select 결과(ResultSet)를 결합 
-- 두 select 결과가 컬럼 수가 맞지 않으면 오류
-- 두 select 결과가 컬럼 수만 맞으면 컬럼 순서 상관없이 relation이 생성된다.

-- UNION: 합집합
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    category_code = 10  -- 2,3,4,11,12,17
UNION
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price < 9000; --  1,2,3,4,10,12,13,17,21




-- INTERSECT : 교집합
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    category_code = 10  -- 2,3,4,11,12,17
INTERSECT
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price < 9000; --  1,2,3,4,10,12,13,17,21



-- UNION ALL : 합집합 + 교집합
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    category_code = 10  -- 2,3,4,11,12,17
UNION ALL
SELECT 
    menu_code,
    menu_name,
    menu_price,
    category_code,
    orderable_status
FROM
    tbl_menu
WHERE
    menu_price < 9000; --  1,2,3,4,10,12,13,17,21


-- 차집합 : MySQL에서 연산자를 제공 X -> SubQuery이용


SELECT
    a.menu_code,
    a.menu_name,
    a.menu_price,
    a.category_code,
    a.orderable_status, b.menu_code
FROM
    tbl_menu a
LEFT JOIN (SELECT  -- 1,2,3,4,10,12,13,17,21
		menu_code,
		menu_name,
		menu_price,
		category_code,
		orderable_status
	FROM
		tbl_menu
	WHERE
		menu_price < 9000) b on (a.menu_code = b.menu_code)




WHERE
    b.menu_code IS NULL;






    