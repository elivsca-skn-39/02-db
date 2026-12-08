-- 10_ddl.sql

/*
# DDL (Data Definition Language)
# - 데이터베이스 스키마(객체)를
#   만들고(CREATE), 수정하고(ALTER), 삭제(DROP)하는 구문
# - DDL 구문은 실행 시 바로 DB에 반영된다

# [주의사항]
# *** 절대 DML과 DDL을 혼용해서 작성하지 말자 ***
# 1. DML 구문 수행 -> 트랜잭션에 담김
# 2. 중간에 DDL 구문 수행
# 3. 트랜잭션 내용이 자동 COMMIT
*/

-- # =================================
-- ### create table
/* [작성법]
   create table [if not exists] 테이블명(
     컬럼1 자료형 [제약조건|auto increment] [default] [comment],
     컬럼2 자료형 [제약조건] [default] [comment],
     컬럼3 자료형 [제약조건] [default] [comment],
     ...
   );
 */

-- # auto_increment : 숫자 자동 증가 옵션
-- # 기본적으로 PK 컬럼에만 사용 가능

create table product(
  id    int primary key auto_increment comment '상품식별코드', 
  name  varchar(100) not null comment '상품명', 
  price int not null default 0 comment '상품가격',
  created_at datetime default current_timestamp comment '상품등록일시'
);


-- 생성한 테이블 조회
select * from product; 

-- 테이블의 DDL 구문 확인
show create table product;

-- 테이블 설명 조회
desc product;


-- 테이블의 메타정보를 조회하는 구문
select
    *
from
    information_schema.tables
where
    table_schema = 'menudb'
and
    table_name = 'product';


-- product 테이블에 데이터 추가(INSERT)
insert into product(name) values('텀블러');
select * from product;

insert into product(name, price) values('머그컵', 5000);
select * from product;




