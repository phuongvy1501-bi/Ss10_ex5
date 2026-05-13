-- 1. Khởi tạo cấu trúc bảng cho 2 chi nhánh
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

-- 2. Chèn dữ liệu mẫu (có cả trường hợp trùng ID để kiểm thử)
INSERT INTO Records_North VALUES (1, 'Nguyen Van A', 'Flu', '2026-04-28');
INSERT INTO Records_South VALUES (1, 'Le Thi B', 'Cold', '2026-04-28');

-- 3. Tạo View tổng hợp bằng UNION ALL
CREATE VIEW National_Record_View AS
SELECT Record_ID, Patient_Name, Diagnosis, Record_Date, 'North' AS Branch_Name
FROM Records_North
UNION ALL
SELECT Record_ID, Patient_Name, Diagnosis, Record_Date, 'South' AS Branch_Name
FROM Records_South;

-- 4. Kiểm thử dữ liệu
SELECT * FROM National_Record_View;
-- # Kết quả mong đợi:
-- Record_ID=1, Patient_Name='Nguyen Van A', Branch_Name='North'
-- Record_ID=1, Patient_Name='Le Thi B', Branch_Name='South'
-- => Dữ liệu KHÔNG bị mất, cả hai bản ghi đều hiển thị nhờ UNION ALL.

-- 5. Nhận xét
-- # UNION ALL giúp gộp dữ liệu từ nhiều bảng mà không tạo thêm bảng vật lý.
-- # Cột ảo Branch_Name cho phép phân biệt bản ghi đến từ chi nhánh nào.
-- # Nếu có trùng ID giữa các chi nhánh, View vẫn hiển thị đầy đủ cả hai dòng.
-- # Đây là cách “ảo hóa” dữ liệu, giải quyết phân mảnh mà không tốn thêm dung lượng lưu trữ.
