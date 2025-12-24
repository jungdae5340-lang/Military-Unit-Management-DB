 create database Armybase4;
 use ArmyBase4;
 
 create table 소대(
	소대번호 char(10)	 not null,
	소대명 char(10),
	소대위치 char(30),
	primary key(소대번호)
 );
 Insert into 소대 Values('PL_HQ','본부소대', '중대 행정반 2층');
 Insert into 소대 Values('PL_01','제 1소대', '제 1생활관 1층');
 Insert into 소대 Values('PL_02','제 2소대', '제 2생활관 1층');
 Insert into 소대 Values('PL_WP','화기소대', '화기중대 막사');
 Insert into 소대 Values('PL_MT','정비소대', '정비고 1층');
 Insert into 소대 Values('PL_SP','보급소대', '보급창고 1층');
 Insert into 소대 Values('PL_TR','수송소대', '수송반 막사');
 Insert into 소대 Values('PL_CM','통신소대', '통신실 중대막사');
 Insert into 소대 Values('PL_RC','수색소대', '수색대 막사');
 select *
 from 소대;
 
 create table 군인(
	군번 char(10) not null,
	이름 char(10),
	계급 char(10),
	월급 int,
	혈액형 char(5),
	입대일 char(15),
	소대번호 char(10),
	primary key(군번),
	foreign key(소대번호) references 소대(소대번호)
 );
 -- 수송소대
 Insert into 군인 Values('23511968','김정대', '병장', 1500000, 'A형', '2023-07-24', 'PL_TR');
 Insert into 군인 Values('23703411','배정현', '병장', 1500000, 'B형', '2023-01-30', 'PL_TR');
 -- 본부소대(HQ)
 Insert into 군인 Values('18019875','이지훈', '대위', 2900000, 'AB형', '2018-11-25', 'PL_HQ');
 Insert into 군인 Values('24180429','민복기', '일병', 1100000, 'O형', '2024-06-11', 'PL_HQ');
 Insert into 군인 Values('23991054','윤어진', '상병', 1300000, 'AB형', '2023-10-19', 'PL_HQ');
 -- 제 1소대(01)
 Insert into 군인 Values('21819875','서시윤', '중위', 2650000, 'A형', '2021-06-30', 'PL_01');
 Insert into 군인 Values('23556109','노윤호', '상병', 1300000, 'A형', '2023-10-20', 'PL_01');
 Insert into 군인 Values('24880023','신우철', '이병', 900000, 'B형', '2024-09-01', 'PL_01');
 -- 제 2소대(02)
 Insert into 군인 Values('22124590','정진우', '소위', 2300000, 'A형', '2022-01-05', 'PL_02');
 Insert into 군인 Values('24901763','오석윤', '일병', 1100000, 'B형', '2024-05-29', 'PL_02');
 Insert into 군인 Values('24450912','박진수', '일병', 1100000, 'AB형', '2024-05-29', 'PL_02');
 -- 화기소대(WP)
 Insert into 군인 Values('23678234','이동진', '상병', 1300000, 'B형', '2023-08-13', 'PL_WP');
 Insert into 군인 Values('23031587','박현빈', '상병', 1300000, 'A형', '2023-08-20', 'PL_WP');
 -- 정비소대(MT)
 Insert into 군인 Values('23223658','경규현', '병장', 1500000, 'A형', '2023-05-17', 'PL_MT');
 Insert into 군인 Values('23719346','최강영', '상병', 1300000, 'A형', '2023-12-20', 'PL_MT');
 -- 보급소대(SP)
 Insert into 군인 Values('24405678','최인서', '일병', 1100000, 'B형', '2024-04-19', 'PL_SP');
 Insert into 군인 Values('24338210','노경환', '이병', 900000, 'AB형', '2024-10-16', 'PL_SP');
 -- 통신소대(CM)
 Insert into 군인 Values('23852937','이지혁', '병장', 1500000, 'B형', '2023-04-04', 'PL_CM');
 Insert into 군인 Values('24607481','주준환', '일병', 900000, 'A형', '2024-02-28', 'PL_CM');
 -- 수색소대(RC)
 Insert into 군인 Values('23305070','이주노', '병장', 1800000, 'AB형', '2023-01-03', 'PL_RC');
 Insert into 군인 Values('24947510','천태준', '병장', 1800000, 'AB형', '2023-01-03', 'PL_RC');
 select * 
 from 군인;
 
 create table 부양가족(
	군번 char(10) not null,
	이름 char(10),
	관계 char(10),
	성별 char(5),
	primary key(군번, 이름),
	foreign key(군번) references 군인(군번)
 );
 Insert into 부양가족 Values('23511968', '김종연', '부','남');
 Insert into 부양가족 Values('23703411', '황인화', '모','여');
 Insert into 부양가족 Values('24180429', '오민영', '여자친구', '여');
 Insert into 부양가족 Values('23991054', '최임경', '지인', '여');
 Insert into 부양가족 Values('23556109', '오하윤', '지인','여');
 Insert into 부양가족 Values('24880023', '윤소연', '지인','여');
 Insert into 부양가족 Values('24901763', '이동찬', '동창','남');
 Insert into 부양가족 Values('24450912', '성주원', '남동생','남');
 Insert into 부양가족 Values('23678234', '한건욱', '친형','남');
 Insert into 부양가족 Values('23031587', '김영아', '친누나','여');
 Insert into 부양가족 Values('23223658', '류수아', '여동생','여');
 Insert into 부양가족 Values('23719346', '권혁남', '대학 후배','남');
 Insert into 부양가족 Values('24405678', '조희상', '지인','남');
 Insert into 부양가족 Values('24338210', '조현준', '지인','남');
 Insert into 부양가족 Values('23852937', '최은혁', '남동생','남');
 Insert into 부양가족 Values('24607481', '최준영', '부','남');
 Insert into 부양가족 Values('23305070', '박지우', '여동생','여');
 Insert into 부양가족 Values('24947510', '김수현', '모','여');
 select *
 from 부양가족;
 
 create table 진료기록(
	진료번호 char(10),
	진료일자 char(15),
	병명 char(50),
	진료내용 char(50),
	군의관소견 char(100),
	군번 char(10),
	primary key(진료번호),
	foreign key(군번) references 군인(군번)
 );
 Insert into 진료기록 Values('DR01','2024-10-20','발목 염좌','행군 중 발목 접지름','압박붕대 및 냉찜질','23511968');
 Insert into 진료기록 Values('DR02','2024-11-10','급성 위염','복부 통증 및 구토 증세','경구약 처방, 3일간 안정 및 작업 금지','23703411');
 Insert into 진료기록 Values('DR03','2024-02-28','긴장성 두통','업무 과다로 인한 후두부 통증 호소','휴식 및 타이레놀 처방, 스트레스 관리 필요.','23991054');
 Insert into 진료기록 Values('DR04','2024-03-31','무좀 (족부백선)','발가락 사이 가려움 및 피부 벗겨짐','항진균제 연고 처방, 전투화 건조 및 양말 자주 교체 지도.','23556109');
 Insert into 진료기록 Values('DR05','2024-04-01','사격장 소음 노출','이명 증상 호소','청력 검사 권유, 당분간 사격 훈련 제외.','23678234');
 Insert into 진료기록 Values('DR06','2024-05-13','고열을 동반한 감기','38.5도 고열 및 인후통, 기침','해열제 및 항생제 처방, 격리 조치.','23031587');
 Insert into 진료기록 Values('DR07','2024-06-30','일광화상','야외 훈련 후 피부 발적 및 수포 발생','냉찜질 및 화상 연고 처방, 햇빛 노출 금지.','23031587');
 Insert into 진료기록 Values('DR08','2024-07-17','차량 정비 중 찰과상','날카로운 장비에 손가락 베임','파상풍 주사, 소독 및 밴드 처치 완료.','23223658');
 Insert into 진료기록 Values('DR09','2024-08-22','화학물질 접촉성 피부염','정비 작업 중 사용한 유류로 팔에 발진 발생','스테로이드 연고 처방, 작업 시 보호 장갑 착용 의무화.','23719346');
 Insert into 진료기록 Values('DR10','2024-09-03','만성 요통','휴식 권고','물리치료 병행, 무거운 짐 들기 자제.','23852937');
 Insert into 진료기록 Values('DR11','2024-01-11','외상 후 스트레스 장애 (PTSD) 의심','특수 임무 복귀 후 악몽 및 과도한 불안 증세','정밀 심리 상담 및 정신 건강 전문의 전원 조치 필요. 임무 조정.','23305070');
 Insert into 진료기록 Values('DR12','2023-08-30','수면 부족','잦은 야근 및 스트레스로 인한 불면','휴식 권유 및 수면 유도제 처방, 상담 필요.','22124590');
 select * from 진료기록;
 
 create table 휴가기록(
	휴가번호 char(10) not null,
	휴가시작일 char(15),
	휴가종료일 char(15),
	휴가종류 char(10),
	군번 char(10),
	primary key(휴가번호),
	foreign key(군번) references 군인(군번)
 );
 Insert into 휴가기록 Values('V01','2024-10-20','2024-10-30','정기휴가','23511968');
 Insert into 휴가기록 Values('V02','2024-11-30','2024-12-04','정기휴가','23703411');
 Insert into 휴가기록 Values('V03','2023-09-22','2023-10-01','특별휴가','18019875');
 Insert into 휴가기록 Values('V04','2024-09-10','2024-09-20','정기휴가','24180429');
 Insert into 휴가기록 Values('V05','2024-04-01','2024-04-07','포상휴가','23991054');
 Insert into 휴가기록 Values('V06','2023-01-01','2023-01-04','특별휴가','21819875');
 Insert into 휴가기록 Values('V07','2024-02-21','2024-02-28','포상휴가','23556109');
 Insert into 휴가기록 Values('V08','2024-12-25','2025-01-01','포상휴가','24880023');
 Insert into 휴가기록 Values('V09','2023-12-30','2024-01-09','특별휴가','22124590');
 Insert into 휴가기록 Values('V10','2024-12-19','2024-12-26','정기휴가','24901763');
 Insert into 휴가기록 Values('V11','2024-11-25','2024-11-30','포상휴가','24450912');
 Insert into 휴가기록 Values('V12','2024-03-20','2024-03-26','정기휴가','23678234');
 Insert into 휴가기록 Values('V13','2024-04-28','2024-05-01','포상휴가','23031587');
 Insert into 휴가기록 Values('V14','2024-06-23','2024-06-30','정기휴가','23223658');
 Insert into 휴가기록 Values('V15','2024-07-04','2024-07-10','포상휴가','23719346');
 Insert into 휴가기록 Values('V16','2024-10-22','2024-10-27','정기휴가','24405678');
 Insert into 휴가기록 Values('V17','2024-12-05','2024-12-11','포상휴가','24338210');
 Insert into 휴가기록 Values('V18','2024-03-01','2024-03-10','정기휴가','23852937');
 Insert into 휴가기록 Values('V19','2024-11-11','2024-11-15','포상휴가','24607481');
 Insert into 휴가기록 Values('V20','2024-08-01','2024-08-15','정기휴가','23305070');
 Insert into 휴가기록 Values('V21','2024-09-16','2024-09-30','포상휴가','24947510');
 select * from 휴가기록;
 
 create table 상벌기록(
	기록번호 char(10) not null,
	상벌구분 char(5),
	날짜 char(15),
	점수 char(5),
	사유 char(100),
	군번 char(10),
	primary key(기록번호),
	foreign key(군번) references 군인(군번)
 );
 Insert into 상벌기록 Values('A1','상','2024-06-05', '7', '장거리 수송 임무 무사고 달성','23511968');
 Insert into 상벌기록 Values('P2','벌','2024-05-30', '-7', '운전 중 휴대폰 사용 적발','23703411');
 Insert into 상벌기록 Values('A3','상','2024-05-25', '5', '중대 주요 업무 보고서 우수 작성','24180429');
 Insert into 상벌기록 Values('A4','상','2024-05-10', '3', '행사 준비 중 적극적인 지원','23991054');
 Insert into 상벌기록 Values('A5','상','2024-04-15', '5', '분기 전투력 측정 우수 사수 선정','23556109');
 Insert into 상벌기록 Values('P6','벌','2024-12-10', '-5', '야간 경계 근무 중 졸음 적발','24880023');
 Insert into 상벌기록 Values('A7','상','2024-11-30', '5', '대대급 전술 훈련에서 뛰어난 활약','24901763');
 Insert into 상벌기록 Values('A8','상','2024-10-01', '7', '분기 전투력 측정 우수 소대 선정','24450912');
 Insert into 상벌기록 Values('P9','벌','2024-06-18', '-7', '야간 경계 근무 중 졸음 적발','23678234');
 Insert into 상벌기록 Values('A10','상','2024-05-01', '5', '대대급 전술 훈련에서 뛰어난 활약','23031587');
 Insert into 상벌기록 Values('A11','상','2024-05-10', '7', '긴급 차량 정비 신속 처리','23223658');
 Insert into 상벌기록 Values('A12','상','2024-05-10', '5', '정비 장비 사용 중 안전 수칙 준수','23719346');
 Insert into 상벌기록 Values('P13','벌','2024-11-13', '-5', '중요 물자 재고 관리 착오','24405678');
 Insert into 상벌기록 Values('A14','상','2024-09-14', '3', '창고 정리정돈 및 환경 개선 노력','24338210');
 Insert into 상벌기록 Values('A15','상','2024-04-01', '5', '통신망 불량 보고 및 신속 복구','23852937');
 Insert into 상벌기록 Values('P16','벌','2024-11-11', '-3', '보안 장비 관리 소홀','24607481');
 Insert into 상벌기록 Values('A17','상','2024-04-20', '15', '고난도 수색 임무 완벽 수행','23305070');
 Insert into 상벌기록 Values('A18','상','2024-04-20', '10', '특수 임무 중 인명 구조 유공','24947510');
 select * from 상벌기록;
 
 create table 소속변경이력(
	변경순번 int not null,
	이전소대명 char(10),
	변경일자 char(15),
	변경사유 char(100),
	군번 char(10),
	primary key(변경순번),
	foreign key(군번) references 군인(군번)
 );

  Insert into 소속변경이력 Values(1,'PL_02','2024-03-01', '정비 특기병 수급으로 타 소대 전출','23511968');
  Insert into 소속변경이력 Values(2,'PL_MT','2024-04-15', '특기병 재분류에 따른 보직 변경','23678234');
  Insert into 소속변경이력 Values(3,'PL_HQ','2024-11-01', '장기 복무 심사 합격 및 보직 이동','24405678');
  Insert into 소속변경이력 Values(4,'PL_TR','2024-06-05', '징계로 인한 행정 보직 해제','23556109');
  Insert into 소속변경이력 Values(5,'PL_SP','2024-12-01', '간부 충원 부족으로 임시 파견 복귀','24901763');
  Insert into 소속변경이력 Values(6,'PL_01','2024-07-15', '중대장 추천에 의한 수색 임무 지원','21819875');
  Insert into 소속변경이력 Values(7,'PL_CM','2024-08-01', '의가사 사유에 따른 타 소대 전출','23852937');

 select * from 소속변경이력;
 
 create table 훈련(
	훈련번호 char(10) not null,
	훈련이름 char(40),
	훈련장소 char(20),
	훈련예산 int,
	군번 char(10),
	임무시작날짜 char(20),
	primary key(훈련번호),
	foreign key(군번) references 군인(군번)
 );
 Insert into 훈련 Values('TR001','대대 전술 훈련','대대 전술 훈련장', 5000000,'18019875', '2024-05-15');
 Insert into 훈련 Values('TR002', '시가지 전투 훈련', '도시 지역 훈련장', 8000000, '18019875', '2024-06-01');
 Insert into 훈련 Values('TR003', '특수정찰 임무', '산악 지대', 12000000, '18019875', '2024-07-01');
 Insert into 훈련 Values('TR004', '긴급 차량 정비 교육', '정비고', 2500000, '21819875', '2024-09-01');
 Insert into 훈련 Values('TR005', '전술 통신망 구축 훈련', '산악 지형', 6000000, '21819875', '2024-10-01');
 Insert into 훈련 Values('TR006', '군수품 재고 관리 교육', '보급창고', 800000, '22124590', '2024-11-01');
 Insert into 훈련 Values('TR007', '기초 전투 기술 훈련', '연병장', 100000, '22124590', '2024-12-01');
 select * from 훈련;
 
 create table 참여(
	군번 char(10) not null,
	훈련번호 char(10) not null,
	역할 char(20),
	기간 char(15),
	평가점수 int,
	primary key(군번, 훈련번호),
	foreign key(군번) references 군인(군번),
	foreign key(훈련번호) references 훈련(훈련번호)
 );
 -- TR001 대대전술훈련
 Insert into 참여 Values('18019875', 'TR001', '중대장', '3일', 95);
 Insert into 참여 Values('24880023', 'TR001', '소총수', '3일', 88);
 Insert into 참여 Values('24901763', 'TR001', '팀원', '3일', 92);
 Insert into 참여 Values('23678234', 'TR001', '화기 지원', '3일', 90);
 Insert into 참여 Values('23305070', 'TR001', '선두 정찰', '3일', 98);
 -- TR002 시가지 전투 훈련
 Insert into 참여 Values('18019875', 'TR002', '중대장', '2일', 85);
 Insert into 참여 Values('24450912', 'TR002', '팀장', '2일', 91);
 Insert into 참여 Values('23678234', 'TR002', '저격수', '2일', 87);
 Insert into 참여 Values('23031587', 'TR002', '저격수', '2일', 96);
 -- TR003 특수정찰 임무 훈련
 Insert into 참여 Values('18019875', 'TR003', '중대장', '5일', 95);
 Insert into 참여 Values('23305070', 'TR003', '팀 리더', '5일', 99);
 Insert into 참여 Values('24947510', 'TR003', '정찰 조원', '5일', 97);
 -- TR004 긴급 차량 정비 교육
 Insert into 참여 Values('21819875', 'TR004', '소대장', '1일', 92);
 Insert into 참여 Values('23511968', 'TR004', '운전병', '1일', 88);
 Insert into 참여 Values('23703411', 'TR004', '운전병', '1일', 88);
 -- TR005 전술 통신망 구축 훈련
 Insert into 참여 Values('21819875', 'TR005', '소대장', '4일', 94);
 Insert into 참여 Values('23852937', 'TR005', '망 설치병', '4일', 90);
 Insert into 참여 Values('24607481', 'TR005', '행정 지원', '4일', 82);
 -- TR006 군수품 재고 관리 교육
 Insert into 참여 Values('22124590', 'TR006', '소대장', '2일', 100);
 Insert into 참여 Values('24405678', 'TR006', '계원', '2일', 95);
 Insert into 참여 Values('24338210', 'TR006', '계원', '2일', 95);
 Insert into 참여 Values('23223658', 'TR006', '인사 지원', '2일', 90);
 -- TR007 기초 전투 기술 훈련
 Insert into 참여 Values('22124590', 'TR007', '소대장', '1일', 99);
 Insert into 참여 Values('24180429', 'TR007', '교육생', '1일', 78);
 Insert into 참여 Values('23556109', 'TR007', '교육생', '1일', 70);
 Insert into 참여 Values('23719346', 'TR007', '교육생', '1일', 65);
 select * from 참여;
 
 create table 담당관(
	담당관번호 char(10),
	이름 char(10),
	공신력 int,
	primary key(담당관번호)
 );
 Insert into 담당관 Values('CM001', '정진욱', 98); -- 훈련 담당
 Insert into 담당관 Values('CM002', '안경모', 95); -- 훈련 담당
 Insert into 담당관 Values('CM003', '서혜원', 87); -- 의무 담당
 Insert into 담당관 Values('CM004', '유준석', 74); -- 의무 담당
 Insert into 담당관 Values('CM005', '오찬웅', 99); -- 보급 담당
 Insert into 담당관 Values('CM006', '박병훈', 100); -- 보급 담당
 Insert into 담당관 Values('CM007', '전민영', 70); -- 훈련용 모형 등 담당
 select * from 담당관;
 
 create table 보급품(
	보급품번호 char(10) not null,
	물품명 char(20),
	가격 int,
	primary key(보급품번호)
 );
 Insert into 보급품 Values('WP001', 'K-2 소총', 1200000);
 Insert into 보급품 Values('WP002', 'K-3 경기관총', 4500000);
 Insert into 보급품 Values('WP003', 'K-4 고속유탄발사기', 15000000);
 Insert into 보급품 Values('WP004', '9mm 권총', 800000);
 Insert into 보급품 Values('WP005', '대전차 로켓', 6000000);
 Insert into 보급품 Values('WP006', '수류탄', 50000);
 Insert into 보급품 Values('WP007', '5.56mm 탄약 1000발', 500000);
 Insert into 보급품 Values('WP008', '박격포탄', 150000);
 Insert into 보급품 Values('WP009', '대검', 40000);
 Insert into 보급품 Values('MT010', '전투식량 (10개)', 80000);
 Insert into 보급품 Values('MT011', '응급처치 키트', 35000);
 Insert into 보급품 Values('MT012', '통신용 배터리', 15000);
 Insert into 보급품 Values('MT013', '디젤 연료 200L', 300000);
 Insert into 보급품 Values('MT014', '엔진 오일', 45000);
 Insert into 보급품 Values('MT015', '전투화', 120000);
 Insert into 보급품 Values('MT016', '천막 세트', 400000);
 Insert into 보급품 Values('MT017', '정수 알약', 20000);
 Insert into 보급품 Values('MT018', '의료용 소독제', 10000);
 select * from 보급품;
 
 create table 무기(
	보급품번호 char(10) not null,
	물품명 char(20),
	가격 int,
	파괴력 char(30),
	유효사거리 char(10),
	primary key(보급품번호),
	foreign key(보급품번호) references 보급품(보급품번호)
 );
 Insert into 무기 Values('WP001', 'K-2 소총', 1200000, '중급', '460m');
 Insert into 무기 Values('WP002', 'K-3 경기관총', 4500000, '강력', '800m');
 Insert into 무기 Values('WP003', 'K-4 고속유탄발사기', 15000000, '광범위 폭발', '1500m');
 Insert into 무기 Values('WP004', '9mm 권총', 800000, '약함', '50m');
 Insert into 무기 Values('WP005', '대전차 로켓', 6000000, '최강/장갑 관통', '500m');
 Insert into 무기 Values('WP006', '수류탄', 50000, '단거리 폭발', '30m');
 Insert into 무기 Values('WP007', '5.56mm 탄약 1000발', 500000, 'N/A', 'N/A');
 Insert into 무기 Values('WP008', '박격포탄', 150000, '광범위 살상', '6000m');
 Insert into 무기 Values('WP009', '대검', 40000, '근접 살상', '근접');
 select * from 무기;
 
 create table 물자(
	보급품번호 char(10) not null,
	물품명 char(20),
	가격 int,
	유통기한 char(20),
	용도 char(20),
	primary key(보급품번호),
	foreign key(보급품번호) references 보급품(보급품번호)
 );
 Insert into 물자 Values('MT010', '전투식량 (10개)', 80000, '2025-12-31', '식량/영양');
 Insert into 물자 Values('MT011', '응급처치 키트', 35000, '2026-06-01', '의료/응급');
 Insert into 물자 Values('MT012', '통신용 배터리', 15000, '2027-01-01', '장비 운용');
 Insert into 물자 Values('MT013', '디젤 연료 200L', 300000, 'N/A', '차량 운용');
 Insert into 물자 Values('MT014', '엔진 오일', 45000, 'N/A', '차량 정비');
 Insert into 물자 Values('MT015', '전투화', 120000, 'N/A', '피복/보호');
 Insert into 물자 Values('MT016', '천막 세트', 400000, 'N/A', '야영/숙영');
 Insert into 물자 Values('MT017', '정수 알약', 20000, '2026-10-01', '식수 확보');
 Insert into 물자 Values('MT018', '의료용 소독제', 10000, '2025-11-01', '의료/위생');
 select * from 물자;
 
 create table 무기정보이력(
	정비번호 char(10) not null,
	정비비용 int,
	정비내용 char(80),
	보급품번호 char(10),
	primary key(정비번호),
	foreign key(보급품번호) references 무기(보급품번호)
 );
 Insert into 무기정보이력 Values('RV001', 50000, '총열 교체 및 기능 점검', 'WP001');
 Insert into 무기정보이력 Values('RV002', 150000, '급탄 불량 해결 및 노리쇠 수리', 'WP002');
 Insert into 무기정보이력 Values('RV003', 300000, '유압 시스템 정비 및 도색', 'WP003');
 Insert into 무기정보이력 Values('RV004', 20000, '안전장치 재조정 및 분해 청소', 'WP004');
 Insert into 무기정보이력 Values('RV005', 0, '발사대 외관 점검 및 윤활', 'WP005');
 Insert into 무기정보이력 Values('RV006', 0, '유효기간 점검 (정상)', 'WP006');
 Insert into 무기정보이력 Values('RV007', 100000, '보관함 습기 제거 및 방청 처리', 'WP007');
 Insert into 무기정보이력 Values('RV008', 0, '보관 상태 점검 (양호)', 'WP008');
 Insert into 무기정보이력 Values('RV009', 5000, '날 연마 및 손잡이 교체', 'WP009');
 select * from 무기정보이력;
 
 create table 무기재구성(
	상위무기번호 char(10) not null,
	하위무기번호 char(10) not null,
	재구성내용 char(50),
	보급품번호 char(10),
	primary key(상위무기번호, 하위무기번호),
	foreign key(보급품번호) references 무기(보급품번호)
 );

-- k-2 소총 재구성
Insert into 무기재구성 Values('WP001', 'SCOPE01', 'k-2에 대검 부착', 'WP009'); -- k-2에 대검 부착
Insert into 무기재구성 Values('WP001', 'AMMOSET', 'k-2의 사용 보급품은 탄약', 'WP007'); -- k-2의 사용 보급품은 탄약
Insert into 무기재구성 Values('WP001', 'GRIP01', 'k-2에 보조무기(권총) 부착', 'WP004'); -- k-2에 보조무기(권총) 부착
-- k-3 경기관총 재구성
Insert into 무기재구성 Values('WP002', 'SCOPE02', 'k-3에 사용 보급품은 탄약', 'WP007'); 
Insert into 무기재구성 Values('WP002', 'TRIPOD', ' k-3에 9mm권총 부착', 'WP004'); -- k-3에 9mm권총 부착
-- k-4 고속유탄발사기 재구성
Insert into 무기재구성 Values('WP003', 'SIGHT03', 'k-4에 박격포탄을 부품처럼 사용', 'WP008'); -- k-4는 박격포탄을 부품처럼 사용
-- 대전차로켓 재구성
Insert into 무기재구성 Values('WP005', 'MISSILE', '로켓에 수류탄을 부착', 'WP006'); -- 로켓에 수류탄을 부착
Insert into 무기재구성 Values('WP005', 'SIGHT05', '로켓의 조준경에 탄약을 연결', 'WP007'); -- 로켓의 조준경에 탄약을 연결
Insert into 무기재구성 Values('WP005', 'TRIGGER', '로켓 발사대에 대검 부착', 'WP009'); -- 로켓 발사대에 대검 부착

 select * from 무기재구성;
 
 create table 훈련자원(
	훈련번호 char(10) not null,
	보급품번호 char(10) not null,
	담당관번호 char(10) not null,
	수량 int,
	primary key(훈련번호, 보급품번호, 담당관번호),
	foreign key(훈련번호) references 훈련(훈련번호),
	foreign key(보급품번호) references 보급품(보급품번호),
	foreign key(담당관번호) references 담당관(담당관번호)
 );
 -- TR001 대대전투 훈련(전투, 탄약, 물자)
 Insert into 훈련자원 Values('TR001', 'WP001', 'CM001', 15);
 Insert into 훈련자원 Values('TR001', 'WP007', 'CM006', 3);
 Insert into 훈련자원 Values('TR001', 'MT010', 'CM006', 5);
 -- TR002 시가지 전투 훈련(권총, 의료)
 Insert into 훈련자원 Values('TR002', 'WP004', 'CM002', 4);
 Insert into 훈련자원 Values('TR002', 'MT011', 'CM003', 2);
 -- TR003 특수정찰 임무(고가 무기, 대검)
 Insert into 훈련자원 Values('TR003', 'WP005', 'CM001', 1);
 Insert into 훈련자원 Values('TR003', 'WP009', 'CM002', 5);
 -- TR004: 긴급 차량 정비 교육 (정비 물자)
 Insert into 훈련자원 Values('TR004', 'MT013', 'CM005', 10);
 Insert into 훈련자원 Values('TR004', 'MT014', 'CM005', 8);
 -- TR005: 전술 통신망 구축 훈련 (특수 물자)
 Insert into 훈련자원 Values('TR005', 'MT012', 'CM005', 20);
 -- TR006: 군수품 재고 관리 교육 (피복)
 Insert into 훈련자원 Values('TR006', 'MT015', 'CM006', 30);
 -- TR007: 기초 전투 기술 훈련 (공통 물자)
 Insert into 훈련자원 Values('TR007', 'WP006', 'CM007', 10);
 Insert into 훈련자원 Values('TR007', 'MT018', 'CM003', 5);
 Insert into 훈련자원 Values('TR007', 'MT016', 'CM006', 2);
 Insert into 훈련자원 Values('TR007', 'MT017', 'CM004', 10);
 select * from 훈련자원;


 -- Q1. 전체 인원 파악
 --  "우리 중대에 소속된 모든 인원의 명단을 입대일이 빠른 순서(고참 순)대로 정렬하여
 --   계급을 파악하고 보고하시오.

 SELECT 군번, 이름, 계급, 입대일, 소대번호
 FROM 군인
 ORDER BY 입대일 ASC;


 -- Q2. 특정 소대 인원 점검
 -- 현재 '제1소대(PL_01)'에 배치되어 있는 소대원들의 정보를 조회하시오.

 SELECT *
 FROM 군인
 WHERE 소대번호 = 'PL_01';

 -- Q3. 긴급 의료 지원 대상 파악
 -- 작전 중 긴급 수혈이 필요한 비상 상황에 대비하여,
 -- 혈액형이 'A형'인 군인의 군번과 이름을 구하시오.

 SELECT 군번, 이름, 혈액형
 FROM 군인
 WHERE 혈액형 = 'A형';


 -- Q4. 신병 전입 교육 대상자 선정
 -- 부대 적응 교육을 실시해야 한다.
 -- 2024년 5월 1일 이후에 입대한 신병들의 명단을 입대일 순으로 구하시오.

 SELECT 이름, 계급, 입대일, 소대번호
 FROM 군인
 WHERE 입대일 >= '2024-05-01';

 -- Q5. 고가 장비 관리 현황
 -- 보급 창고에 있는 물품 중 단가가 
 -- 100만 원 이상인 고가 장비 및 물자의 목록을 가격이 비싼 순서대로 보고하시오.

 SELECT 보급품번호, 물품명, 가격
 FROM 보급품
 WHERE 가격 >= 1000000
 ORDER BY 가격 DESC;

 -- Q6. 인원 검색 (성명 확인)
 -- 행정 서류 착오가 있어 확인이 필요하다. 
 -- 성이 '이'씨인 모든 군인의 군번과 계급을 조회하여 명단을 구하시오.

 SELECT 군번, 이름, 계급
 FROM 군인
 WHERE 이름 LIKE '이__'; -- WHERE 이름 LIKE '이%';

 -- Q7. 우수 담당관 선별
 -- 이번 주요 훈련을 믿고 맡길 수 있는, 
 -- 업무 평가(공신력) 점수가 90점 이상인 우수 담당관의 명단을 확보하시오.

 SELECT 담당관번호, 이름, 공신력
 FROM 담당관
 WHERE 공신력 >= 90;

 -- Q8. 대규모 훈련 예산 파악
 -- 2024년에 계획되었던 훈련 중 예산이 
 -- 500만 원 이상 투입되는 대규모 전술 훈련의 목록과 훈련 장소를 파악하시오.

 SELECT 훈련번호, 훈련이름, 훈련장소,훈련예산
 FROM 훈련
 WHERE 훈련예산 >= 5000000;

 -- Q9. 포상휴가 대상자 1차 필터링
 -- 포상 휴가 심사를 위해, 징계나 벌점이 아닌 '상점'을 받은 기록만 구하여,
 -- 어떤 사유로 상점을 받았는지 조회하시오.

 SELECT 기록번호,군번,상벌구분,점수,사유
 FROM 상벌기록
 WHERE 점수 > 0;

 -- Q10. 가족 초청 행사 지원
 -- 어버이날 부대 개방 행사에 아버지,어머니들을 초청하려 한다.
 -- 부양가족 중 관계가 '부 또는 모'로 등록된 가족들의 현황을 파악하시오.

SELECT 군번, 이름, 관계, 성별
FROM 부양가족
WHERE 관계 IN ('부','모');

-- Q11. 소속 소대 정보 통합 조회
-- 지휘관 지시로 모든 군인의 이름과 그들이 소속된
-- 소대명과 소대 위치를 한눈에 볼 수 있도록 보고하시오.

SELECT 이름, 소대명, 소대위치
FROM 군인, 소대
WHERE 소대.소대번호 IN (
						SELECT 소대.소대번호
						FROM 소대
						WHERE 군인.소대번호 = 소대.소대번호
						);

-- Q12. 훈련 참여 내역 상세 조회
-- 어떤 군인이 어떤 훈련에 참여하여 무슨 역할을 수행하고 몇 점을 받았는지,
-- 군인 이름-훈련명-역할을 매칭하여 평가점수와 함께 상세히 보고하시오.

SELECT 이름, 훈련이름, 역할, 평가점수
FROM 군인, 훈련, 참여
WHERE 군인.군번=참여.군번 AND 참여.훈련번호=훈련.훈련번호 AND 참여.훈련번호=훈련.훈련번호;


-- Q13. 계급별 인원 통계
-- 현재 우리 부대의 계급별 인원 분포가 어떻게 되는지 각 계급별 인원 수를 집계하여 보고하시오.

SELECT 계급, COUNT(*) AS '인원 수'
FROM 군인
GROUP BY 계급
ORDER BY '인원 수' DESC;

-- Q14. 훈련별 평균 평가 점수 산출
-- 각 훈련의 성취도를 평가하고자 한다. 훈련별 평균 평가 점수를 산출하여 난이도를 가늠하시오.

SELECT 훈련.훈련이름, AVG(평가점수) AS '평가점수'
FROM 훈련, 참여
WHERE 훈련.훈련번호=참여.훈련번호
GROUP BY 훈련.훈련이름;

-- Q15. 무기 종류별 최고가 및 최저가 파악
-- 예산 효율화를 위해 등록된 무기 중 가장 비싼 무기와 가장 저렴한 무기의 가격을 각각 파악하시오.

SELECT MAX(가격) AS '무기 최고가', MIN(가격) AS '무기 최저가'
FROM 보급품
WHERE 보급품번호 IN(SELECT 보급품번호 FROM 무기);

-- Q16. 특정 기간 입대자 조회
-- 2023년 하반기(7월~12월)에 입대한 인원을 대상으로 면담을 진행하려 한다.
-- 해당 기간 내 입대자의 이름, 계급, 입대일 구하시오.

SELECT 이름, 계급, 입대일
FROM 군인
WHERE 입대일 BETWEEN '2023-07-01' AND '2023-12-31';

-- Q17. 과밀집된 소대 식별
-- 소대원이 3명 이상인 소대는 분대를 재편성해야 한다.
-- 소대원이 3명 이상인 소대 번호와 인원 수를 보고하시오.

 SELECT 소대번호, COUNT(*) AS '소대 인원 수'
 FROM 군인
 GROUP BY 소대번호
 HAVING COUNT(*) >= 3;

 -- Q18. 총 무기 정비 예산 산출
 -- 현재까지 무기 정비에 들어간 총 비용 합계를 산출하여 다음 분기 예산을 계획하시오.

  SELECT SUM(정비비용) AS '총 정비비용'
  FROM 무기정보이력;

  -- Q19. 군인 진급 처리
  -- 신우철이병이 오늘부로 일병으로 진급하였다.
  -- 해당 군인의 계급 정보를 '일병'으로 수정하시오.

  UPDATE 군인
  SET 계급 = '일병'
  WHERE 이름 = '신우철' AND 계급 = '이병';
  SELECT * 
  FROM 군인
  WHERE 이름 = '신우철';

  -- Q20. 잘못 입력된 진료 기록 삭제
  -- 진료 번호 'DR06' 기록은 오기입된 데이터임이 확인되었다.
  -- 해당 진료 기록을 데이터베이스에서 영구 삭제하시오.

  DELETE FROM 진료기록
  WHERE 진료번호 = 'DR06';
  SELECT * FROM 진료기록;


  -- Q21. 고참 병사 목록 뷰 생성 (VIEW 생성)
  -- 병장 또는 상병인 고참 병사 명단은 자주 조회되므로, 
  -- 접근 편의성을 위해 'VeteranSoldier'라는 뷰(View)로 생성하시오

 CREATE VIEW VeteranSoldier
 AS SELECT 군번, 이름, 계급, 소대번호
	 FROM 군인
	 WHERE 계급 IN('병장','상병')
 SELECT * FROM VeteranSoldier;

 -- Q22. 평가 이상의 평가를 받은 훈련 참여자 조회
 -- 전체 훈련 참여자 평균 평가 점수보다 높은 점수를 받은
 -- 우수 참여자의 명단을 조회하여 포상 대상자를 선별하시오.

 SELECT 참여.군번, 군인.이름, 참여.평가점수
 FROM 군인,참여 
 WHERE 군인.군번=참여.군번 AND 참여.평가점수 > (SELECT AVG(평가점수) FROM 참여);

 -- Q23. 소대별 최선임자 정보 조회
 -- 각 소대별로 가장 먼저 입대한 군인의 정보(이름, 입대일)를
 -- 조회하여 모든 소대의 최선임자를 파악하시오.

 SELECT 군인.이름, 군인.입대일, 군인.소대번호
 FROM 군인
 WHERE 군인.입대일 = (SELECT MIN(입대일)
					  FROM 군인, 소대
					  where 군인.소대번호 = 소대.소대번호
					  );

-- Q24. 담당관이 배정되지 않은 훈련 목록
-- 담당관이 아직 배정되지 않은 훈련이 있는지 확인하시오.

 SELECT 훈련번호, 훈련이름
 FROM 훈련
 WHERE 훈련번호 NOT IN (
						SELECT 훈련번호
						FROM 훈련자원
						WHERE 담당관번호 IS NOT NULL
						);


 -- Q25. 직계 가족 수당 지급 대상자 조회
 -- 부양가족 수당은 직계 존비속 및 형제자매(부, 모, 친누나, 친형, 남동생, 여동생)에게만 지급된다.
 -- 친구나 지인을 제외한 실제 수당 지급 대상 군인을 조회하시오

 SELECT 군인.이름, 군인.군번, COUNT(부양가족.이름) AS '지급 가능 대상 가족 수'
 FROM 군인,부양가족
 WHERE 군인.군번=부양가족.군번 AND 부양가족.관계 IN ('부','모','친누나','친형','여동생','남동생')
 GROUP BY 군인.이름, 군인.군번
 HAVING COUNT(부양가족.이름) >= 1; 

 -- Q26. 보급품 가격 컬럼 추가
 -- 향후 보급품의 공급처 정보를 관리할 필요가 생겼다.
 -- 보급품 테이블에 '공급업체명' 컬럼을 추가하시오.

 ALTER TABLE 보급품 ADD 공급업체명 CHAR(30) NULL;
 SELECT * 
 FROM 보급품;

 -- Q27. 사용하지 않는 훈련자원 테이블 컬럼 삭제
 -- 훈련자원 테이블의 '비고' 컬럼을 추가한 후 해당 컬럼을 삭제하시오.


 ALTER TABLE 훈련자원 ADD 비고 CHAR(30) NULL;
 ALTER TABLE 훈련자원 DROP COLUMN 비고;
 SELECT * FROM 훈련자원;

 -- Q28. 특정 부품의 사용처 조회 (재귀적 관계 활용)
 -- 현재 재고가 부족한 'SCOPE01(조준경)' 부품이 어떤 무기 체계에 장착되어
 -- 사용되고 있는지 상위 무기 정보를 파악하시오.

  SELECT 무기재구성.하위무기번호 AS 부품, 무기재구성.상위무기번호 AS 장착된무기, 보급품.물품명 AS 무기이름
  FROM 무기재구성, 보급품
  WHERE 무기재구성.상위무기번호=보급품.보급품번호 AND 무기재구성.하위무기번호 = 'SCOPE01';

  -- Q29. 상점 고득점 획득자 조회
  -- 5점을 초과하는 높은 상점을 받은 이력이 있는 군인을 '고득점자'로 분류하고,
  -- 해당 상점을 몇 번이나 받았는지 조회하시오.

  SELECT 군인.이름, 군인.계급, COUNT(*) AS '상점 고득점자'
  FROM 상벌기록, 군인
  WHERE 군인.군번=상벌기록.군번 AND 상벌기록.점수 > 5
  GROUP BY 군인.이름, 군인.계급
  HAVING COUNT(*) >= 1;

  -- Q30. 진료 기록이 없는 건강한 군인 조회
  -- 입대 후 한 번도 의무대를 방문하지 않은(진료 기록이 없는)
  -- '무사고 건강 병사'를 파악하고자 한다. 해당 인원을 조회하시오.


 SELECT 군번, 이름, 계급
 FROM 군인
 WHERE 군번 NOT IN (SELECT DISTINCT 군번 FROM 진료기록);

 -- Q31. 부대 배치 현황 뷰 생성
 -- 군인의 인적 사항과 소속 소대 정보를 매번 조인하여 조회하는 것은 번거롭다.
 -- 군인 정보와 소대 정보가 합쳐진 가상 테이블을 생성하시오.

 CREATE VIEW SoldierInfo AS
 SELECT 군인.군번, 군인.이름, 군인.계급, 소대.소대명, 소대.소대위치
	FROM 군인, 소대
	WHERE 군인.소대번호=소대.소대번호
 SELECT * FROM SoldierInfo;

