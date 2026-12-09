/*
# TCL(Transaction Control Language)
# - 트랜잭션 제어 언어
# - COMMIT, ROLLBACK, SAVEPOINT 등이 있음

# Transaction이란?
# - 한 번에 수행될 DML 논리적 작업 단위 (추가, 수정, 삭제)
# - 하나의 트랜잭션을 이용해서 관련 작업을
#   한 번에 완료 또는 취소할 수 있게하기 위해서 사용
# ====================================================
# MySQL은 기본적으로 Autocommit 활성화 상태
*/

-- 자동 커밋 해제
-- 1) 위에 보이는 '자동커밋' 체크 해재
-- 2) set autocommit = off; 실행

set autocommit = off;


--  COMMIT : DML로 인한 변경 사항(Transaction)을 DB에 반영
--  ROLLBACK : DML 변경 사항을 취소 (Transaction 내부 내용 폐기)


-- 트랜잭션 시작 == 이후 실행되는 DML 구문을 트랜잭션에 저장하겠다
start transaction;

select * -- select가 영향을 주진 않지만 TX에는 들어감.
from tbl_menu 
where menu_code = 21; -- TX 추가(select)

-- 21번 메뉴의 판매 가능 여부를 N으로 변경
update tbl_menu
set
  orderable_status = 'N'
where
  menu_code = 21; -- TX 추가(update)


-- 20번 메뉴 삭제
delete 
from tbl_menu
where menu_code = 20; -- TX 추가(delete)


-- 새로운 메뉴 추가
INSERT INTO tbl_menu
VALUES(null,
       'TX테스트',
       3000,
       5,
       'N');  -- TX 추가(insert)

select * from tbl_menu; 

-- # 수정 후 COMMIT을 수행하지 않았는데
-- # 조회 시 수정 내용이 반영된 것 처럼 보이는 이유
-- # -> 실제 DB에 반영은 안됐지만, 조회 시
-- #    트랜잭션에 저장된 DML 구문을 반영해서 보여줌
-- TX에 들어간 건 아직 반영이 안된 것 커밋해야 반영

rollback; -- TX를 아무것도 없던 상태로 되돌린다. 
          -- == DML로 인한 변경 사항을 되돌림

select * from tbl_menu; 



-- 다시 삽입
INSERT INTO tbl_menu
VALUES(null,
       'TX테스트',
       3000,
       5,
       'N');  

-- INSERT 내용을 실제 DB에 반영
commit;

select * from tbl_menu; -- 조회해서 'TX테스트' 있는지 확인
rollback;
select * from tbl_menu; -- rollback 후 결과 확인 , 커밋이 된 상태라 값이 그대로 남아있음 

-- insert한 행 삭제
delete
from tbl_menu
where menu_code = 24;

commit;

select * from tbl_menu;



