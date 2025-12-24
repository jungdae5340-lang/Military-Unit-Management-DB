# 🪖 Military Unit Management System (RDBMS)

이 프로젝트는 군 부대의 **인원 관리, 소대 편성, 계급 체계**를 효율적으로 관리하기 위해 설계된 관계형 데이터베이스(RDBMS) 구축 프로젝트입니다.
기획부터 요구사항 분석, 개념/논리/물리적 설계를 거쳐 실제 SQL 구현까지의 전 과정을 포함합니다.

## 📂 Project Resources
- **Source Code:** [`military_db_schema.sql`](./military_db_schema.sql) (Table Creation & Data Insertion)
- **Design Document:** [`Project_Presentation.pdf`](./Project_Presentation.pdf) (Full Database Design Process)

---

## 📊 Database Design (ERD)
데이터의 무결성을 보장하고 중복을 최소화하기 위해 **제3정규화(3NF)**까지 고려하여 설계했습니다.

![ERD Diagram](erd_diagram.png)
*(위 `erd_diagram.png` 자리에 네가 PPT에서 캡처한 ERD 이미지 파일을 넣으세요)*

### 🛠️ Key Design Features
1.  **계급 체계의 분리 (Rank Table):**
    - 계급(Rank)을 별도 테이블로 분리하여 승진 누락이나 계급 체계 변경 시 유연하게 대처하도록 설계했습니다.
2.  **소대별 보직 관리 (Platoon & Role):**
    - `본부중대`, `정비소대` 등 소대별 특성에 따라 소속 병사들을 그룹화하여 관리합니다.
3.  **참조 무결성 강화 (Foreign Keys):**
    - 모든 병사는 반드시 존재하는 소대와 계급을 참조하도록 FK 제약조건을 설정하여 데이터 오류를 방지했습니다.

---

## 💻 SQL Implementation Details

### 1. Table Structure (Schema)
핵심이 되는 `SOLDIER`(병사) 테이블과 `PLATOON`(소대) 테이블의 관계를 정의했습니다.

```sql
/* SQL 코드 예시 (네 코드 중 일부를 발췌) */
CREATE TABLE PLATOON (
    PLATOON_ID INT PRIMARY KEY,
    PLATOON_NAME VARCHAR(50) NOT NULL,
    LOCATION VARCHAR(100)
);

CREATE TABLE SOLDIER (
    SOLDIER_ID INT PRIMARY KEY,
    NAME VARCHAR(30) NOT NULL,
    PLATOON_ID INT,
    RANK_ID INT,
    FOREIGN KEY (PLATOON_ID) REFERENCES PLATOON(PLATOON_ID)
);
