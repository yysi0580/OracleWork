DELETE FROM
EMP_01
WHERE EMP_ID 301;
SAVEPOINT SP;
INSERT INTO EMP_01
VALUES(401,'박세종','인사관리부');
ROLLBACK TO SP;
DELETE FROM EMP_01
WHERE EMP_ID IN (301,400);


DELETE FROM EMP_01
WHERE EMP_ID =300;

CREATE TABLE TEST (
TID NUMBER);-- 트렌잭션의 모든 내용은 자동 COMMIT됨

ROLLBACK; -- 소용없음


/*
    < VIEW >
    SELECT 문을 저장해둘 수 있는 객체
    (자주 쓰는 긴 SELECT문을 젖아해두면 매번 긴 SELECT문을 다시 기술할 필요 없음)
    임시테이블 같은 존재(실ㅈ 데이터가 담겨있는거 아님 => 논리적인 테이블)
    
*/
-- '한국'에서 근무하는 사원들의 사번, 이름, 부서명 급여, 근무국가명 조회 
SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
  FROM EMPLOYEE
  JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID)
  JOIN LOCATION ON (LOCATION_ID = LOCAL_CODE)
  JOIN NATIONAL USING (NATIONAL_CODE)
 WHERE NATIONAL_NAME = '한국';
 
-- '러시아'에서 근무하는 사원들의 사번, 이름, 부서명 급여, 근무국가명 조회 
SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
  FROM EMPLOYEE
  JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID)
  JOIN LOCATION ON (LOCATION_ID = LOCAL_CODE)
  JOIN NATIONAL USING (NATIONAL_CODE)
 WHERE NATIONAL_NAME = '러시아';

-- '일본'에서 근무하는 사원들의 사번, 이름, 부서명 급여, 근무국가명 조회 
SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
  FROM EMPLOYEE
  JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID)
  JOIN LOCATION ON (LOCATION_ID = LOCAL_CODE)
  JOIN NATIONAL USING (NATIONAL_CODE)
 WHERE NATIONAL_NAME = '일본';
--------------------------------------------------------------------------------
/*
    1. VIEW 생성 방법
    
    [표현법]
    CREATE VIEW 뷰명
    AS 서브쿼리;
*/
CREATE VIEW EMP_VIEW
AS SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
  FROM EMPLOYEE
  JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID)
  JOIN LOCATION ON (LOCATION_ID = LOCAL_CODE)
  JOIN NATIONAL USING (NATIONAL_CODE);

SELECT * FROM EMP_VIEW
WHERE NATIONAL_NAME = '한국';
--------------------------------------------------------------------------------
/*
    * 뷰 컬럼에 별칭 부여 
      서브쿼리의 SELECT절에 함수식이나 산술연산식이 기술되어있는 경우에는 반드시 별칭 부여
*/
-- 전 사원의 사번, 사원명, 직급명, 성별(남/여), 근무년수를 조회할 수 있는 SELECT문을 뷰(VW_EMP_JOB)로 정의
--CREATE OR REPLACE VIEW 뷰명 => 겹치는 이름의 뷰가 존재하면 뷰를 덮어쓰기, 뷰가 없다면 생성
CREATE OR REPLACE VIEW VW_EMP_JOB AS
SELECT EMP_ID,
       EMP_NAME 사원명,
       JOB_NAME 직급명,
       DECODE(SUBSTR(EMP_NO, 8, 1),
              '1', '남',
              '2', '여',
              '3', '남',
              '4', '여') AS "성별",
       EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM HIRE_DATE) AS "근무년수"
  FROM EMPLOYEE
  JOIN JOB USING (JOB_CODE);
SELECT * FROM VW_EMP_JOB;

-- 여성 사원의 사원명, 직급명 조회
SELECT 사원명, 직급명
  FROM VW_EMP_JOB
  WHERE 성별 = '여';
  
  SELECT *
  FROM VW_EMP_JOB
  WHERE 근무년수 >= 20;
--------------------------------------------------------------------------------
/*
    * 뷰 삭제
      DROP VIEW 뷰명;
      
*/
DROP VIEW VW_EMP_JOB;
/*
    * VIEW에서 DML사용가능
      생성된 뷰를 이용하여 DML(INSERT, UPDATE,DELETE)사용가능
      뷰를 통해서 조작하게 되면 실제 데이터가 담겨있는테이블에 반영됨
*/

CREATE OR REPLACE VIEW VW_JOB AS
SELECT JOB_CODE,
       JOB_NAME FROM JOB;
-- 뷰를 통해서 INSERT
INSERT INTO VW_JOB VALUES('J8','인턴');
COMMIT;
  
  
-- 뷰를 통해서 UPDATE
UPDATE VW_JOB
SET JOB_NAME = '알바'
WHERE JOB_CODE = 'J8';
  
UPDATE FROM VW_JOB
WHERE JOB_CODE = 'J8';
  
/*
    * DML명령어 조작이 불가능한경우가 더 많음
    1) 뷰에 정의되지 않은 컬럼을 조작하려고 하는 경우
    2) 뷰에 정의되지 않은 컬럼중에 베이스테이블상에 NOT NULL 제약조건이 지정되어있는 경우
    3) 산술연산식 또는 함수식이 정의되어 있는 경우
    4) 그룹함수나  GROUP BY절이 포함된 경우
    5) DISTINCT 구문이 포함된 경우
    6) JOIN을 이용하여 여러 테이블을 연결시켜놓은 경우
*/  
 -- 1) 뷰에 정의되지 않은 컬럼을 조작하려고 할 때
CREATE OR REPLACE VIEW VW_JOB
AS SELECT JOB_CODE
FROM JOB;

INSERT INTO VW_JOB(JOB_CODE,JOB_NAME)VALUES('J8','인턴');
  
-- UPDATE
UPDATE VW_JOB
SET JOB_NAME = '인턴'
WHERE JOB_CODE = 'J7';

--DELETE (오류)
DELETE
FROM VW_JOB
WHERE JOB_NAME = '사원';
  
--  2) 뷰에 정의되지 않은 컬럼중에 베이스테이블상에 NOT NULL 제약조건이 지정되어있는 경우
CREATE OR REPLACE VIEW VW_JOB
AS SELECT JOB_NAME
FROM JOB;
-- INSERT (오류 : 베이스테이블에 JOB_CODE가 PROMARY KEY여서 NULL 값을 가지면
INSERT INTO VW_JOB VALUES('인턴');

-- UPDATE
UPDATE VW_JOB
SET JOB_NAME = '알바'
WHERE JOB_NAME = '사원';

ROLLBACK;
-- DELETE (성공일수도 오류일수도 있음. 외래키가 걸려있어 자식테이블에서 값을 사용하면 삭제 불가)
DELETE FROM VW_JOB 
 WHERE JOB_NAME = '사원';
 
 -- 3) 산술연산식 또는 함수식이 정의되어 있는 경우
 
CREATE OR REPLACE VIEW VW_EMP_SAL
AS SELECT EMP_ID,EMP_NAME,SALARY, SALARY*12 연봉
FROM EMPLOYEE;

--INSERT (오류 - 연봉은 베이스테이블에 없음)
INSERT INTO VW_EMP_SAL VALUES(400, '김상진', 3000000, 36000000);

--UPDATE(오류 - 연봉 없음)
UPDATE VW_EMP_SAL 
SET 연봉 = 45000000
WHERE EMP_ID = 300;

--UPDATE
UPDATE VW_EMP_SAL 
SET SALARY = 2500000
WHERE EMP_ID = 301;

-- DELETE 
DELETE FROM VW_EMP_SAL 
 WHERE 연봉 = 72000000;
 
 
--     4) 그룹함수나  GROUP BY절이 포함된 경우

CREATE VIEW VW_GROUP_DEPT
AS SELECT DEPT_CODE, SUM(SALARY) 합계, CEIL(AVG(SALARY)) 평균
     FROM EMPLOYEE
 GROUP BY DEPT_CODE;
 
 -- INSERT
 INSERT INTO VW_GROUP_DEPT VALUES('D3', 8000000, 4000000);
 
--UPDATE(오류 : 뷰에 대한 데이터 조작이 부적합합니다
UPDATE VW_GROUP_DEPT
SET 합계 =  8000000
WHERE DEPT_CODE = 'D1';

SELECT EMP_ID,EMP_NAME,SALARY 
  FROM EMPLOYEE
 WHERE DEPT_CODE = 'D1';
 
 -- DELETE(오류) 
DELETE FROM VW_GROUP_DEPT
WHERE 합계 = 5210000;
--    5) DISTINCT 구문이 포함된 경우
CREATE OR REPLACE VIEW VW_DI_JOB
AS SELECT DISTINCT JOB_CODE
FROM EMPLOYEE;

-- INSERT (오류 : 입력데이터 타입 x)
 INSERT INTO VW_DI_JOB VALUES('J8');

--UPDATE(오류 : J7이 여러개임)
UPDATE VW_DI_JOB
SET JOB_CODE =  'J8'
WHERE JOB_CODE = 'J7';
--6) JOIN을 이용하여 여러 테이블을 연결시켜놓은 경우
CREATE OR REPLACE VIEW VW_JOIN
AS SELECT EMP_ID,EMP_NAME,DEPT_TITLE
FROM EMPLOYEE
JOIN DEPARTMENT ON (DEPT_CODE = DEPT_ID);
--INSERT (오류)
 INSERT INTO VW_JOIN VALUES(300, '황미혜','총무부');

--UPDATE
UPDATE VW_JOIN
SET EMP_NAME ='김새로'
WHERE EMP_ID = 200;

--UPDATE
UPDATE VW_JOIN
SET DEPT_TITLE ='인사관리부'
WHERE EMP_ID = 200;


 -- DELETE
 DELETE FROM VW_JOIN
 WHERE EMP_ID = 200;

--------------------------------------------------------------------------------
/*
    * VIEW 옵션
    [상세표현식] CREATE [OR REPACE] [FORCE = NOFORCE] VIEW 뷰명
    AS 서브쿼리
    [WITH CHECK OPTION]
    [WITH READ ONLY]
    
    1) OR REPACE : 기존에 동잃나 뷰가 있으면 갱신하고, 없으면 새로 생성
    FORCE = NOFORCE
    서브쿼리에 기술된 테이블이 존재하지 않아도 뷰를 생성함
    서브쿼리에 기술된 테이블이 존재해야만 뷰가 생성됨(생략시 기본값)
    3) WITH CHECK OPTION : DML시 서브쿼리에 기술된 조건에 부합한 값으로만 DML 가능
    4) WITH READ ONLY ; 뷰에 대해 조회만 가늘(DML문 수행불가)
*/
-- 2) FORCE | NOFORCE
-- NOFORCE
CREATE OR REPLACE NOFORCE VIEW VW_JOIN
AS SELECT TCODE, TNAME, TCONTENT
FROM TT; -- TT테이블이 없기 때문에 오류

CREATE OR REPLACE FORCE VIEW VW_JOIN
AS SELECT TCODE, TNAME, TCONTENT
FROM TT; -- TT테이블이 없기 때문에 오류

-- VW_EMP VIEW를 사용하려면 TT테이블을 생성해야만 사용가능함
CREATE TABLE TT(
    TCODE NUMBER,
    TNAME VARCHAR2(20),
    TCONTENT VARCHAR2(100)
    );
--INSERT (오류)
INSERT INTO VW_JOIN VALUES(1, '나경영','내용삽입');

--3) WITH CHECK OPTION     
--WITH CHECK OPTION 안쓰고
CREATE OR REPLACE VIEW VW_EMP
AS SELECT *
     FROM EMPLOYEE
    WHERE SALARY >= 3000000;
    
    SELECT * FROM VW_EMP;
    
    
--


CREATE OR REPLACE VIEW VW_EMP
AS SELECT *
     FROM EMPLOYEE
    WHERE SALARY >= 3000000
WITH CHECK OPTION;

UPDATE VW_EMP SET SALARY = 2000000
WHERE EMP_ID = 217; -- 오류

UPDATE VW_EMP SET SALARY = 4000000
WHERE EMP_ID = 217;
ROLLBACK;

/*
    
    [표현식]
    CREATE SEQUENCE 시퀀스명
    [START WITH 시작숫자]              -> 처음 발생시킬 시작값 지정(기본값 1)
    [INCREMENT BY 숫자]               -> 몇씩 증가시킬 것인지(기본값 1)
    [MAXVALUE 숫자]                   -> 최대값 지정
    [MAXVALUE 숫자]                   -> 최소값 지정(기본값 1)
    [CYCLE | NOCYCLE]                 -> 값 순환 여부 지정(기본값 NOCYCLE)
    [NOCACHE |CACHE 바이트 크기]       -> 캐시 메모리 할당(기본값 CACHE 20)
    
    * 캐시메모리 : 미리 발생될 값들을 생성해서 저장해두는 공간
                 매번 호출될때마다 새롭게 번호를 생성하는게 아니라
                 캐시메모리에 미리 생성된 값들을 가져다 쓸 수 있음(속도가 빨라짐)
                 접속이 해제되면 => 캐시메모리에 미리 만들어둔 번호들은 다 날라감
*/
-- 시퀀스 생성
CREATE SEQUENCE SEQ_TEST;
SELECT 

/*
    레처런스 변수 : EID, ENAME, DTITLE, NCODE
    참조 컬럼 : EMP_ID, EMP_NAME, DEPT_TITLE, NATIONAL_CODE
    일반 변수 : TEAM(소속)
    
    실행 : 사용자가 입력한 사번의 사번, 이름, 부서명, 근무국가코드를 변수에 대입
          단) NCODE값이 KO일경우 => TEAM변수에 '국내팀'
              NCODE값이 KO가 아니면 => TEAM변수에 '해외팀'
              
    출력 : 사번, 이름, 부서명, 소속출력
          
*/









DECLARE
    EID   NUMBER;
    ENAME VARCHAR2(20);
    PI    CONSTANT NUMBER := 2.14;
BEGIN
    EID   := &번호;
    ENAME := '&이름';
    
    DBMS_OUTPUT.PUT_LINE('EID   : ' || EID);
    DBMS_OUTPUT.PUT_LINE('ENAME : ' || ENAME);
    DBMS_OUTPUT.PUT_LINE('PI    : ' || PI);
END;

/*
    3) IF-ELSE문
        IF 조건식1 THEN 실행내용1;
        ELSIF 조건식2 THEN 실행내용1;
        ELSIF 조건식2 THEN 실행내용1
        ELSE 실행내용4;
        END IF;
*/

-- 사용자로 부터 점수를 입력받아 학점 출력
-- 변수2개 필요. (점수. 학점)
DECLARE
    SCORE NUMBER;
    GRADE CHAR(1);
BEGIN
    SCORE :+ &점수;
    
    IF SCORE >= 90 THEN GRADE := 'A';
    ELSIF SCORE >= 80 THEN GRADE := 'B';
    ELSIF SCORE >= 70 THEN GRADE := 'C';
    ELSIF SCORE >= 60 THEN GRADE := 'D';
    ELSE THEN GRADE := 'F';
    END IF;
END;
/
    
    -- 당신의 점수는 ??점이고 , 학점은 ?학점입니다.
    
   DBSM_OUTPUT.PUT_LINE('당신의 점수는'||SCORE||'점이고 , 학점은'|| GRADE||'학점입니다.');
   END;
   -- 문제
/*
    사용자에게 입력받은 사번의 급여를 조회하여 SAL 변수에 입력하고
    500만원 이상이면 '고급'
    300만원 이상 500만원 미만이면 '중급
    300만원 미만이면 '초급'
    
    출력 : 해당 사원의 급여등급은 ?? 입니다
    
*/
DECLARE
    v_empno   EMPLOYEE.EMP_ID%TYPE;   -- 사용자 입력받을 사번
    v_salary  EMPLOYEE.SALARY%TYPE;   -- 조회한 급여 저장 변수
    v_grade   VARCHAR2(10);           -- 급여 등급
BEGIN
    -- 사용자 입력 받기
    v_empno := &사번;

    -- 해당 사원의 급여 조회
    SELECT SALARY
      INTO v_salary
      FROM EMPLOYEE
     WHERE EMP_ID = v_empno;

    -- 급여 등급 판정
    IF v_salary >= 5000000 THEN
        v_grade := '고급';
    ELSIF v_salary >= 3000000 THEN
        v_grade := '중급';
    ELSE
        v_grade := '초급';
    END IF;

    -- 결과 출력
    DBMS_OUTPUT.PUT_LINE('해당 사원의 급여등급은 ' || v_grade || ' 입니다.');
END;
/