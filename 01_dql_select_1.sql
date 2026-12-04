/* SQL(Structured Query Language)
 - 구조화된 질의 언어
 - RDBMS에서 저장된 데이터를 관리, 조작하거나
   DB 구조를 제어할 때 사용하는 언어
 - DB용 언어이다. 

 ## SQL 종류
 - DQL(Data Query Language) - 데이터 질의어
   - 테이블의 데이터를 검색/조회
   - SELECT


 - DML(Data Manipulation Language) - 데이터 조작 언어
   - 테이블에 저장된 값을 삽입, 수정, 삭제
   - INSERT, UPDATE, DELETE


 - DDL(Data Definition Language) - 데이터 정의 언어
 - DCL(Data Control Language)    - 데이터 제어 언어
 - TCL(Transaction Control Language) - 트랜잭션 제어 언어
 */



-- DQL구조
/*
    select 컬럼명 (5)  -- 필수
    from 테이블 (1)  -- 필수
    where 조건절(필터링) (2)
    group by 그룹핑 (3)
    having 조건절(그룹핑에 대해 필터링) (4)
    order by 정렬기준 (6)
    limit 행수제한 (7)
    1. SELECT : 조회하고자 하는 컬럼명을 기술함. 여러개를 기술하고자 하면 쉼표(,)로 구분하고 모든 컬럼 조회시 '*'을 사용
    2. FROM : 조회 대상 컬럼이 포함된 테이블명을 기술
    3. WHERE :
        행을 선택하는 조건을 기술함.
        여러 개의 제한 조건을 포함할 수 있으며, 각각의 제한 조건은 논리 연산자로 연결함
        제한조건을 만족시키는 행들만 Result Set에 포함됨
    4. ORDER BY : 정렬할 컬럼을 기준으로 오름/내림차순 지정
    5. GROUP BY : 행을 그룹핑함
    6. HAVING : 그룹핑된 행을 선택하는 조건을 기술함
*/


-- menudb 데이터베이스(데이터가 담긴 파일) 사용하기 
 use menudb;
-- 이제 입력하는 모든 명령어는 menudb에서 실행이 된다. 

-- tbl_menu 테이블의 모든(*) 데이터(모든 행, 모든 열)를 조회
select * from tbl_menu;

-- menudb 파일에 있는 tbl_menu 테이블 모든 데이터를 조회한다는 의미



-- 조회되는 컬럼(열)을 선택할 수 있다. 
    -- 메뉴 테이블에서 모든 메뉴의 메뉴명, 가격 조회하기

select menu_name, menu_price
from tbl_menu;

-- 메뉴 테이블에서 메뉴명, 카테고리 코드만 조회하기

select menu_name, category_code
from tbl_menu;


-- 조회되는 컬럼에 연산 가능(테이블 각각의 값들을 컬럼이라고 함) == 지정된 컬럼 내부 데이터(컬럼값)들 마다 연산 적용
-- 메뉴 테이블에서 메뉴명, 가격, 부가세(10%), 부가세 포함 전체 가격

select 
    menu_name, 
    menu_price,
    menu_price * 0.1, -- menu_price에 해당되는 각 컬럼에 0.1씩 곱한다. 
    menu_price + (menu_price * 0.1)
    -- menu_price * 1.1
from tbl_menu; -- 세미콜론은 문장이 끝났음을 의미한다.



-- # ===================================================
-- # ResultSet : SELECT 조회 결과 행의 집합
-- # 컬럼명 as 별칭 : ResultSet에 표기되는 컬럼명에 별칭(alias) 부여 가능
-- # ===================================================



select 
  menu_name as 메뉴명,       -- 컬럼명 as 별칭
  menu_price as "메뉴 가격", -- 띄어쓰기를 하면 as의 범위가 띄어쓰기 전까지가 되기 때문에 쌍따옴표를 이용해서 묶어주어야 함, 공백 혹은 특수문자 별칭 지정법이기도 함
  menu_price * 0.1 부가세,   -- 컬럼 별칭 (as 생략)
  menu_price * 1.1 "부가세 포함 가격" -- 컬럼 "별칭" (as 생략)
from 
  tbl_menu;



-- 산술 연산
select
    10 + 3,
    10 - 3,
    10 * 3,
    10 / 3,
    10 div 3,  -- python == // (몫)
    10 % 3,
    10 mod 3;  -- % == modulo (나머지)
-- 테이블이 필요없을 땐 from 테이블명을 생략해도 된다. 


-- # 문자열 연결 처리(이어쓰기)
-- # concat('abc', 'def') == 'abcdef' , 이름 뿐 아니라 데이터에도 적용이 된다. 
-- # 메뉴 테이블에서 메뉴명, 메뉴 가격(원) 조회

-- '' -> 문자열
-- "" -> 컬럼명

select menu_name "메뉴명",
    concat(menu_price, '원') "메뉴 가격(원)"
from tbl_menu;


select 
    category_code -- category_code만 보겠다. 
from 
    tbl_menu; -- 메뉴 테이블에서


-- # DISTINCT 컬럼 값 중복 제거
-- # - 지정된 컬럼의 값이 중복되는 행을 제거해서 조회

-- 해당 식당에 존재하는 메뉴 카테고리 
select
  distinct category_code
from
  tbl_menu; -- 4,5,6,8,9,10,11,12


-- tbl_menu
-- 위에 연결에 menudb와 연결되어있기 때문에 
-- 그 menu db에 테이블을 말한다.







