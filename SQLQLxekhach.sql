/* 1. TẠO DATABASE */

CREATE DATABASE QLXeKhachh;
GO
USE QLXeKhachh;
GO


/* 2. TẠO BẢNG */

-- 1. Thành phố
CREATE TABLE tblThanhPho (
    sMaTP VARCHAR(10) PRIMARY KEY,
    sTenTP NVARCHAR(50)
);

-- 2. Chi nhánh
CREATE TABLE tblChiNhanh (
    sMaCN VARCHAR(10) PRIMARY KEY,
    sTenCN NVARCHAR(50),
    sMaTP VARCHAR(10) FOREIGN KEY REFERENCES tblThanhPho(sMaTP)
);

-- 3. Tài xế
CREATE TABLE tblTaiXe (
    sMaTX VARCHAR(10) PRIMARY KEY,
    sTenTX NVARCHAR(50),
    sSoDT VARCHAR(15),
    sMaCN VARCHAR(10) FOREIGN KEY REFERENCES tblChiNhanh(sMaCN)
);

-- 4. Xe khách
CREATE TABLE tblXeKhach (
    sBienSo VARCHAR(15) PRIMARY KEY,
    sHangXe NVARCHAR(50),
    iSoCho INT,
    fTrongTai FLOAT,
    sLoaiXe NVARCHAR(20),
    sMaCN VARCHAR(10) FOREIGN KEY REFERENCES tblChiNhanh(sMaCN)
);

-- 5. Chuyến đi
CREATE TABLE tblChuyenDi (
    sMaChuyen VARCHAR(10) PRIMARY KEY,
    sBienSo VARCHAR(15) FOREIGN KEY REFERENCES tblXeKhach(sBienSo),
    sMaTX VARCHAR(10) FOREIGN KEY REFERENCES tblTaiXe(sMaTX),
    dNgayDi DATE,
    sGioDi TIME,
    sDiemDen NVARCHAR(50),
    iSoNgayLai INT
);


/* 3. INSERT DỮ LIỆU MẪU */

-- Thành phố
INSERT INTO tblThanhPho VALUES
('TP01', N'Hà Nội'), ('TP02', N'Hải Phòng'), ('TP03', N'Nam Định'),
('TP04', N'Hà Nam'), ('TP05', N'Thái Bình'), ('TP06', N'Ninh Bình'),
('TP07', N'Hòa Bình'), ('TP08', N'Bắc Ninh'), ('TP09', N'Phú Thọ'),
('TP10', N'Quảng Ninh'), ('TP11', N'Lạng Sơn'), ('TP12', N'Cao Bằng'),
('TP13', N'Yên Bái'), ('TP14', N'Lào Cai'), ('TP15', N'Tuyên Quang');

-- Chi nhánh
INSERT INTO tblChiNhanh VALUES
('CN01', N'Chi nhánh Hà Nội 1', 'TP01'),
('CN02', N'Chi nhánh Hà Nội 2', 'TP01'),
('CN03', N'Chi nhánh Hải Phòng', 'TP02'),
('CN04', N'Chi nhánh Nam Định', 'TP03'),
('CN05', N'Chi nhánh Hà Nam', 'TP04'),
('CN06', N'Chi nhánh Thái Bình', 'TP05'),
('CN07', N'Chi nhánh Ninh Bình', 'TP06'),
('CN08', N'Chi nhánh Hòa Bình', 'TP07'),
('CN09', N'Chi nhánh Bắc Ninh', 'TP08'),
('CN10', N'Chi nhánh Phú Thọ', 'TP09'),
('CN11', N'Chi nhánh Quảng Ninh', 'TP10'),
('CN12', N'Chi nhánh Lạng Sơn', 'TP11'),
('CN13', N'Chi nhánh Cao Bằng', 'TP12'),
('CN14', N'Chi nhánh Yên Bái', 'TP13'),
('CN15', N'Chi nhánh Lào Cai', 'TP14');

-- Tài xế
INSERT INTO tblTaiXe VALUES
('TX01', N'Nguyễn Văn A', '0905123456', 'CN01'),
('TX02', N'Trần Văn B', '0912123456', 'CN02'),
('TX03', N'Lê Văn C', '0933123456', 'CN03'),
('TX04', N'Phạm Văn D', '0944123456', 'CN04'),
('TX05', N'Đinh Văn E', '0955123456', 'CN05'),
('TX06', N'Hoàng Văn F', '0966123456', 'CN06'),
('TX07', N'Vũ Văn G', '0977123456', 'CN07'),
('TX08', N'Đoàn Văn H', '0988123456', 'CN08'),
('TX09', N'Bùi Văn I', '0999123456', 'CN09'),
('TX10', N'Phan Văn K', '0909123456', 'CN10'),
('TX11', N'Ngô Văn L', '0910123456', 'CN11'),
('TX12', N'Lưu Văn M', '0921123456', 'CN12'),
('TX13', N'Hà Văn N', '0932123456', 'CN13'),
('TX14', N'Tống Văn O', '0943123456', 'CN14'),
('TX15', N'Kiều Văn P', '0954123456', 'CN15');

-- Xe khách
INSERT INTO tblXeKhach VALUES
('29A-12345', N'Toyota', 45, NULL, N'Xe khách', 'CN01'),
('30B-67890', N'Ford', 16, NULL, N'Xe khách', 'CN02'),
('31C-11111', N'Isuzu', NULL, 3000, N'Xe tải', 'CN03'),
('32D-22222', N'Hyundai', 29, NULL, N'Xe khách', 'CN04'),
('33E-33333', N'Hino', NULL, 5000, N'Xe tải', 'CN05'),
('34F-44444', N'Thaco', 29, NULL, N'Xe khách', 'CN06'),
('35G-55555', N'Mazda', 16, NULL, N'Xe khách', 'CN07'),
('36H-66666', N'Toyota', 45, NULL, N'Xe khách', 'CN08'),
('37I-77777', N'Isuzu', NULL, 4000, N'Xe tải', 'CN09'),
('38K-88888', N'Ford', 29, NULL, N'Xe khách', 'CN10'),
('39L-99999', N'Thaco', 45, NULL, N'Xe khách', 'CN11'),
('40M-00001', N'Hyundai', NULL, 3500, N'Xe tải', 'CN12'),
('41N-00002', N'Hino', NULL, 4500, N'Xe tải', 'CN13'),
('42P-00003', N'Toyota', 16, NULL, N'Xe khách', 'CN14'),
('43Q-00004', N'Ford', 29, NULL, N'Xe khách', 'CN15');

-- Chuyến đi
INSERT INTO tblChuyenDi VALUES
('CD01','29A-12345','TX01','2025-01-01','07:00',N'Hải Phòng',1),
('CD02','30B-67890','TX02','2025-01-02','08:00',N'Hà Nam',1),
('CD03','31C-11111','TX03','2025-01-03','09:00',N'Hải Dương',2),
('CD04','32D-22222','TX04','2025-01-04','10:00',N'Nam Định',1),
('CD05','33E-33333','TX05','2025-01-05','11:00',N'Ninh Bình',1),
('CD06','34F-44444','TX06','2025-01-06','12:00',N'Thái Bình',2),
('CD07','35G-55555','TX07','2025-01-07','13:00',N'Hòa Bình',1),
('CD08','36H-66666','TX08','2025-01-08','14:00',N'Bắc Ninh',1),
('CD09','37I-77777','TX09','2025-01-09','15:00',N'Phú Thọ',2),
('CD10','38K-88888','TX10','2025-01-10','16:00',N'Quảng Ninh',1),
('CD11','39L-99999','TX11','2025-01-11','17:00',N'Lạng Sơn',2),
('CD12','40M-00001','TX12','2025-01-12','18:00',N'Cao Bằng',3),
('CD13','41N-00002','TX13','2025-01-13','19:00',N'Yên Bái',2),
('CD14','42P-00003','TX14','2025-01-14','20:00',N'Lào Cai',3),
('CD15','43Q-00004','TX15','2025-01-15','21:00',N'Tuyên Quang',2);


/* 4. VIEW (5 view) */

CREATE OR ALTER VIEW vw_Xe_Theo_ChiNhanh AS
SELECT x.sBienSo, x.sHangXe, x.iSoCho, x.sLoaiXe, c.sTenCN
FROM tblXeKhach x LEFT JOIN tblChiNhanh c ON x.sMaCN = c.sMaCN;

CREATE OR ALTER VIEW vw_TaiXe_Theo_CN AS
SELECT t.sMaTX, t.sTenTX, t.sSoDT, c.sTenCN
FROM tblTaiXe t LEFT JOIN tblChiNhanh c ON t.sMaCN = c.sMaCN;

CREATE OR ALTER VIEW vw_ChuyenDi_ChiTiet AS
SELECT ch.*, x.sHangXe, t.sTenTX
FROM tblChuyenDi ch
LEFT JOIN tblXeKhach x ON ch.sBienSo = x.sBienSo
LEFT JOIN tblTaiXe t ON ch.sMaTX = t.sMaTX;

CREATE OR ALTER VIEW vw_SoChuyen_TheoNgay AS
SELECT dNgayDi, COUNT(*) AS SoChuyen
FROM tblChuyenDi GROUP BY dNgayDi;

CREATE OR ALTER VIEW vw_SoXe_TheoLoai AS
SELECT sLoaiXe, COUNT(*) AS SoLuong
FROM tblXeKhach GROUP BY sLoaiXe;


/* 5. INDEX (5 index) */

CREATE INDEX IX_Xe_LoaiXe ON tblXeKhach(sLoaiXe);
CREATE INDEX IX_Xe_MaCN   ON tblXeKhach(sMaCN);
CREATE INDEX IX_TX_MaCN   ON tblTaiXe(sMaCN);
CREATE INDEX IX_CD_NgayDi ON tblChuyenDi(dNgayDi);
CREATE INDEX IX_TX_Ten    ON tblTaiXe(sTenTX);

/* 6. PROCEDURE (10 procedure) */

-- 1. Thêm tài xế
CREATE OR ALTER PROCEDURE sp_ThemTaiXe
@sMaTX VARCHAR(10), @sTenTX NVARCHAR(50), @sSoDT VARCHAR(15), @sMaCN VARCHAR(10)
AS
BEGIN
    IF EXISTS(SELECT 1 FROM tblTaiXe WHERE sMaTX=@sMaTX)
        RETURN;
    INSERT INTO tblTaiXe VALUES(@sMaTX,@sTenTX,@sSoDT,@sMaCN);
END;

-- 2. Cập nhật SĐT
CREATE OR ALTER PROCEDURE sp_CapNhatSoDT
@sMaTX VARCHAR(10), @sSoDT VARCHAR(15)
AS
UPDATE tblTaiXe SET sSoDT=@sSoDT WHERE sMaTX=@sMaTX;

-- 3. Xóa tài xế nếu không có chuyến
CREATE OR ALTER PROCEDURE sp_XoaTaiXe
@sMaTX VARCHAR(10)
AS
BEGIN
    IF EXISTS(SELECT 1 FROM tblChuyenDi WHERE sMaTX=@sMaTX)
        RETURN;
    DELETE FROM tblTaiXe WHERE sMaTX=@sMaTX;
END;

-- 4. Thêm xe
CREATE OR ALTER PROCEDURE sp_ThemXe
@sBienSo VARCHAR(15), @sHangXe NVARCHAR(50), @iSoCho INT, @sLoaiXe NVARCHAR(20), @sMaCN VARCHAR(10)
AS
INSERT INTO tblXeKhach(sBienSo,sHangXe,iSoCho,sLoaiXe,sMaCN)
VALUES(@sBienSo,@sHangXe,@iSoCho,@sLoaiXe,@sMaCN);

-- 5. Cập nhật xe
CREATE OR ALTER PROCEDURE sp_CapNhatXe
@sBienSo VARCHAR(15), @iSoCho INT = NULL
AS
UPDATE tblXeKhach SET iSoCho = COALESCE(@iSoCho,iSoCho)
WHERE sBienSo=@sBienSo;

-- 6. Xóa xe nếu không có chuyến
CREATE OR ALTER PROCEDURE sp_XoaXe
@sBienSo VARCHAR(15)
AS
BEGIN
    IF EXISTS(SELECT 1 FROM tblChuyenDi WHERE sBienSo=@sBienSo)
        RETURN;
    DELETE FROM tblXeKhach WHERE sBienSo=@sBienSo;
END;

-- 7. Thêm chuyến
CREATE OR ALTER PROCEDURE sp_ThemChuyen
@sMa VARCHAR(10),@Bien VARCHAR(15),@TX VARCHAR(10),
@Ngay DATE,@Gio TIME,@Diem NVARCHAR(50),@So INT
AS
INSERT INTO tblChuyenDi VALUES(@sMa,@Bien,@TX,@Ngay,@Gio,@Diem,@So);

-- 8. Cập nhật chuyến
CREATE OR ALTER PROCEDURE sp_CapNhatChuyen
@sMa VARCHAR(10),@DiaChi NVARCHAR(50)
AS
UPDATE tblChuyenDi SET sDiemDen=@DiaChi WHERE sMaChuyen=@sMa;

-- 9. Xóa chuyến
CREATE OR ALTER PROCEDURE sp_XoaChuyen
@sMa VARCHAR(10)
AS
DELETE FROM tblChuyenDi WHERE sMaChuyen=@sMa;

-- 10. Tìm tài xế theo tên
CREATE OR ALTER PROCEDURE sp_TimTaiXe
@Ten NVARCHAR(50)
AS
SELECT * FROM tblTaiXe WHERE sTenTX LIKE '%'+@Ten+'%';



/* 7. TRIGGER (10 trigger) */

-- Bảng log
CREATE TABLE Log_Simple(
    id INT IDENTITY PRIMARY KEY,
    TableName NVARCHAR(50),
    Action NVARCHAR(20),
    KeyValue NVARCHAR(50),
    ActionTime DATETIME DEFAULT GETDATE()
);

-- 1 Insert TX
CREATE OR ALTER TRIGGER trg_TX_Insert ON tblTaiXe
AFTER INSERT AS
INSERT INTO Log_Simple(TableName,Action,KeyValue)
SELECT 'tblTaiXe','INSERT',sMaTX FROM inserted;

-- 2 Update TX
CREATE OR ALTER TRIGGER trg_TX_Update ON tblTaiXe
AFTER UPDATE AS
INSERT INTO Log_Simple(TableName,Action,KeyValue)
SELECT 'tblTaiXe','UPDATE',sMaTX FROM inserted;

-- 3 Delete TX
CREATE OR ALTER TRIGGER trg_TX_Delete ON tblTaiXe
AFTER DELETE AS
INSERT INTO Log_Simple(TableName,Action,KeyValue)
SELECT 'tblTaiXe','DELETE',sMaTX FROM deleted;

-- 4 Insert Xe
CREATE OR ALTER TRIGGER trg_Xe_Insert ON tblXeKhach
AFTER INSERT AS
INSERT INTO Log_Simple(TableName,Action,KeyValue)
SELECT 'tblXeKhach','INSERT',sBienSo FROM inserted;

-- 5 Update Xe
CREATE OR ALTER TRIGGER trg_Xe_Update ON tblXeKhach
AFTER UPDATE AS
INSERT INTO Log_Simple(TableName,Action,KeyValue)
SELECT 'tblXeKhach','UPDATE',sBienSo FROM inserted;

-- 6 Delete Xe (check chuyến)
CREATE OR ALTER TRIGGER trg_Xe_Delete ON tblXeKhach
INSTEAD OF DELETE
AS
BEGIN
    IF EXISTS(
        SELECT 1 FROM deleted d JOIN tblChuyenDi c ON c.sBienSo=d.sBienSo
    )
        THROW 50000,'Xe đang có chuyến - không thể xóa',1;

    DELETE FROM tblXeKhach WHERE sBienSo IN (SELECT sBienSo FROM deleted);
END;

-- 7 Insert Chuyến
CREATE OR ALTER TRIGGER trg_CD_Insert ON tblChuyenDi
AFTER INSERT AS
INSERT INTO Log_Simple(TableName,Action,KeyValue)
SELECT 'tblChuyenDi','INSERT',sMaChuyen FROM inserted;

-- 8 Update Chuyến
CREATE OR ALTER TRIGGER trg_CD_Update ON tblChuyenDi
AFTER UPDATE AS
INSERT INTO Log_Simple(TableName,Action,KeyValue)
SELECT 'tblChuyenDi','UPDATE',sMaChuyen FROM inserted;

-- 9 Delete Chuyến
CREATE OR ALTER TRIGGER trg_CD_Delete ON tblChuyenDi
AFTER DELETE AS
INSERT INTO Log_Simple(TableName,Action,KeyValue)
SELECT 'tblChuyenDi','DELETE',sMaChuyen FROM deleted;

-- 10 Trigger kiểm tra số điện thoại không được rỗng
CREATE OR ALTER TRIGGER trg_TX_CheckPhone ON tblTaiXe
AFTER INSERT,UPDATE
AS
IF EXISTS(SELECT 1 FROM inserted WHERE sSoDT IS NULL OR sSoDT='')
    THROW 50001,'Số điện thoại không hợp lệ!',1;


/* 8. CURSOR */

DECLARE @Ma VARCHAR(10), @Ten NVARCHAR(50);
DECLARE curTX CURSOR FOR SELECT sMaTX, sTenTX FROM tblTaiXe;

OPEN curTX;
FETCH NEXT FROM curTX INTO @Ma,@Ten;

WHILE @@FETCH_STATUS=0
BEGIN
    INSERT INTO Log_Simple(TableName,Action,KeyValue)
    VALUES('CURSOR','READ',@Ma);

    FETCH NEXT FROM curTX INTO @Ma,@Ten;
END

CLOSE curTX;
DEALLOCATE curTX;



/* 9. PHÂN QUYỀN (Login – User – Role) */

CREATE LOGIN userXeBus WITH PASSWORD='123456@Abc';
CREATE USER userXeBus FOR LOGIN userXeBus;

CREATE ROLE roleNhanVien;
GRANT SELECT,INSERT,UPDATE ON tblXeKhach TO roleNhanVien;
GRANT SELECT ON tblTaiXe TO roleNhanVien;

EXEC sp_addrolemember 'roleNhanVien','userXeBus';



/* 10. BACKUP / RESTORE */

-- BACKUP
BACKUP DATABASE QLXekhachh
TO DISK = 'D:\Backup\QLXekhachh.bak'
WITH INIT;
GO

-- RESTORE
-- RESTORE FILELISTONLY FROM DISK='D:\Backup\QLXeKhach.bak';

RESTORE DATABASE QLXekhachh_Restore
FROM DISK = 'D:\Backup\QLXekhachh.bak'
WITH MOVE 'QLXekhachh' TO 'D:\Data\QLXekhachh_Restore.mdf',
     MOVE 'QLXekhachh_log' TO 'D:\Data\QLXekhachh_Restore.ldf',
     REPLACE;
GO

USE QLXeKhachh;
GO

/* 1. Tạo Master Key */
CREATE MASTER KEY ENCRYPTION BY PASSWORD = '123@Abc';
GO

/* 2. Tạo Certificate để mã hóa */
CREATE CERTIFICATE certQLXeKhach
WITH SUBJECT = 'Ma hoa thong tin tai xe';
GO

/* 3. Thêm cột lưu dữ liệu mã hóa */
ALTER TABLE tblTaiXe
ADD SoDT_MaHoa VARBINARY(MAX);
GO

/* 4. Mã hóa dữ liệu sSoDT hiện tại */
UPDATE tblTaiXe
SET SoDT_MaHoa = EncryptByCert(Cert_ID('certQLXeKhach'), sSoDT);
GO

/* 5. Xem dữ liệu đã mã hóa */
SELECT sMaTX, sTenTX, SoDT_MaHoa
FROM tblTaiXe;
GO

/* 6. Giải mã số điện thoại */
SELECT 
    sMaTX,
    sTenTX,
    CONVERT(NVARCHAR(20), DecryptByCert(Cert_ID('certQLXeKhach'), SoDT_MaHoa)) AS SoDT_GiaiMa
FROM tblTaiXe;
GO