USE sql_session_10;

CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28');
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');

CREATE VIEW National_Record_View 
AS
SELECT 
	Record_ID,
	Patient_Name,
	Diagnosis,
	Record_Date,
	CASE 
		WHEN 1=1 THEN 'North'
	END AS Branch_Name 
FROM Records_North
UNION ALL
SELECT 
	Record_ID,
	Patient_Name,
	Diagnosis,
	Record_Date,
	CASE 
		WHEN 1=1 THEN 'South'
	END AS Branch_Name 
FROM Records_South;

SELECT * FROM National_Record_View

-- Giải thích được sự khác biệt giữa UNION và UNION ALL trong trường hợp trùng mã bệnh án (Record_ID).
	-- Lệnh UNION mặc định sẽ quét qua kết quả và xóa bỏ các dòng trùng lặp hoàn toàn
	-- Lệnh UNION ALL sẽ ghép nối tất cả, bất chấp trùng lặp