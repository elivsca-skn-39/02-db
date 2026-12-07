-- 07_dql_select_07(set,서브쿼리).sql

-- ### SET OPERATORS(집합 연산)
-- # - 두 개 이상의 select 결과(ResultSet)를 결합 

-- UNION: 합집합

SELECT 
    a.menu_code,
    a.menu_name,
    a.menu_price,
    a.category_code,
    a.orderable_status
FROM
    tbl_menu a
INNER JOIN (SELECT 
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
    a.category_code = 10;