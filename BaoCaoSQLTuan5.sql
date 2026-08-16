IF EXISTS (SELECT * FROM sys.databases WHERE name = 'QlSinhVien')
    DROP DATABASE QlSinhVien;
GO
CREATE DATABASE QlSinhVien;
GO

USE QlSinhVien;
GO
CREATE TABLE BoMon 
(
    maBM VARCHAR(10) PRIMARY KEY,
    tenMon NVARCHAR(50) NOT NULL
);
GO

CREATE TABLE LopHoc 
(
    maLop VARCHAR(10) PRIMARY KEY,
    tenLop VARCHAR(10),
    chuyenNganh VARCHAR(50),
    maBM VARCHAR(10),
    CONSTRAINT FK_LopHoc_BoMon FOREIGN KEY (maBM) REFERENCES BoMon(maBM)
);
GO

CREATE TABLE SinhVien 
(
    msv VARCHAR(10) PRIMARY KEY,
    hoTen NVARCHAR(50) NOT NULL,
    gioiTinh BIT, -- 1: Nam, 0: Nữ
    ngaySinh DATE,
    email VARCHAR(100),
    diemTb FLOAT,
    maLop VARCHAR(10),
    CONSTRAINT FK_SinhVien_LopHoc FOREIGN KEY (maLop) REFERENCES LopHoc(maLop)
);
GO


INSERT INTO dbo.BoMon (maBM, tenMon) VALUES 
('BM001', N'Toán giải tích'),
('BM002', N'Tin văn phòng'),
('BM003', N'Tin cơ sở'),
('BM004', N'Học máy');
GO
INSERT INTO dbo.LopHoc (maLop, tenLop, chuyenNganh, maBM) VALUES 
('L0001', 'P01', 'CNTT1', 'BM001'),
('L0002', 'P02', 'CNTT2', 'BM001'),
('L0003', 'P03', 'CNTT3', 'BM002'),
('L0004', 'P04', 'CNTT4', 'BM003'),
('L0005', 'P05', 'CNTT5', 'BM004');
GO

INSERT INTO dbo.SinhVien (msv, hoTen, gioiTinh, ngaySinh, email, diemTb, maLop) VALUES 
('MSV01', N'Phan Sỹ Tự', 1, '2005-08-24', 'phansytu02@gmail.com', 8.55, 'L0001'),
('MSV02', N'Nguyễn Văn A', 0, '2005-08-24', 'phansytu03@gmail.com', 8.65, 'L0002'),
('MSV03', N'Nguyễn Trang Lăng', 0, '2005-05-20', NULL, NULL, NULL),
('MSV04', N'Lê Văn C', 1, '2005-03-20', 'levanc@gmail.com', 6.95, 'L0004'),
('MSV05', N'Phạm Thị D', 0, '2005-07-12', 'phamthid@gmail.com', 9.10, 'L0005'),
('MSV06', N'Hoàng Văn E', 1, '2005-01-30', 'hoangvane@gmail.com', 7.45, 'L0001'),
('MSV07', N'Võ Thị F', 0, '2005-11-05', 'vothif@gmail.com', 8.25, 'L0002'),
('MSV08', N'Đặng Văn G', 1, '2005-06-18', 'dangvang@gmail.com', 6.75, 'L0003'),
('MSV09', N'Bùi Thị H', 0, '2005-09-22', 'buithih@gmail.com', 9.35, 'L0004'),
('MSV10', N'Nguyễn Văn I', 1, '2005-04-10', 'nguyenvani@gmail.com', 7.90, 'L0005'),
('MSV11', N'Phạm Văn K', 1, '2005-02-14', 'phamvank@gmail.com', 8.05, 'L0001'),
('MSV12', N'Nguyễn Thị L', 0, '2005-12-01', 'nguyenthil@gmail.com', 8.75, 'L0002'),
('MSV13', N'Trần Văn M', 1, '2005-05-25', 'tranvanm@gmail.com', 7.25, 'L0003'),
('MSV14', N'Lê Thị N', 0, '2005-08-08', 'lethin@gmail.com', 9.00, 'L0004'),
('MSV15', N'Hoàng Thị O', 0, '2005-10-28', 'hoangthio@gmail.com', 8.45, 'L0005');
GO
UPDATE dbo.SinhVien 
SET email = '123@gmail.com', 
    diemTb = 9.08, 
    maLop = 'L0001' 
WHERE msv = 'MSV03';
GO

USE QlSinhVien;
GO
-- thêm mới sinh viên
CREATE OR ALTER PROCEDURE sp_SinhVien_Create
    @msv VARCHAR(10),
    @hoTen NVARCHAR(50),
    @gioiTinh BIT,
    @ngaySinh DATE,
    @email VARCHAR(100) = NULL,
    @diemTb FLOAT = NULL,
    @maLop VARCHAR(10) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    -- Kiểm tra trùng mã sinh viên
    IF EXISTS (SELECT 1 FROM dbo.SinhVien WHERE msv = @msv)
    BEGIN
        RAISERROR(N'Mã sinh viên này đã tồn tại trong hệ thống!', 16, 1);
        RETURN;
    END

    -- Kiểm tra mã lớp tồn tại (nếu có truyền mã lớp)
    IF @maLop IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.LopHoc WHERE maLop = @maLop)
    BEGIN
        RAISERROR(N'Mã lớp học không hợp lệ!', 16, 1);
        RETURN;
    END

    INSERT INTO dbo.SinhVien (msv, hoTen, gioiTinh, ngaySinh, email, diemTb, maLop)
    VALUES (@msv, @hoTen, @gioiTinh, @ngaySinh, @email, @diemTb, @maLop);
END;
GO

-- lấy chi tiết sinh viên theo mã sinh viên
CREATE OR ALTER PROCEDURE sp_SinhVien_GetById
    @msv VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        sv.msv,
        sv.hoTen,
        sv.gioiTinh,
        sv.ngaySinh,
        sv.email,
        sv.diemTb,
        sv.maLop,
        lh.tenLop,
        lh.chuyenNganh,
        bm.tenMon
    FROM dbo.SinhVien sv
    LEFT JOIN dbo.LopHoc lh ON sv.maLop = lh.maLop
    LEFT JOIN dbo.BoMon bm ON lh.maBM = bm.maBM
    WHERE sv.msv = @msv;
END;
GO
-- cập nhật thông tin sinh viên
CREATE OR ALTER PROCEDURE sp_SinhVien_Update
    @msv VARCHAR(10),
    @hoTen NVARCHAR(50),
    @gioiTinh BIT,
    @ngaySinh DATE,
    @email VARCHAR(100),
    @diemTb FLOAT,
    @maLop VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.SinhVien WHERE msv = @msv)
    BEGIN
        RAISERROR(N'Không tìm thấy sinh viên cần cập nhật!', 16, 1);
        RETURN;
    END

    IF @maLop IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.LopHoc WHERE maLop = @maLop)
    BEGIN
        RAISERROR(N'Mã lớp học không hợp lệ!', 16, 1);
        RETURN;
    END

    UPDATE dbo.SinhVien
    SET hoTen = @hoTen,
        gioiTinh = @gioiTinh,
        ngaySinh = @ngaySinh,
        email = @email,
        diemTb = @diemTb,
        maLop = @maLop
    WHERE msv = @msv;
END;
GO

--xóa sinh viên
CREATE OR ALTER PROCEDURE sp_SinhVien_Delete
    @msv VARCHAR(10)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.SinhVien WHERE msv = @msv)
    BEGIN
        RAISERROR(N'Không tìm thấy sinh viên để xóa!', 16, 1);
        RETURN;
    END

    DELETE FROM dbo.SinhVien WHERE msv = @msv;
END;
GO

-- truy vấn phân ra và tìm kiếm
CREATE OR ALTER PROCEDURE sp_SinhVien_GetPaged
    @PageIndex INT = 1,             -- Số trang (bắt đầu từ 1)
    @PageSize INT = 5,              -- Số dòng hiển thị mỗi trang
    @Keyword NVARCHAR(50) = NULL,   -- Từ khóa tìm theo Tên hoặc MSV
    @TotalRecords INT OUTPUT        -- Trả về tổng số bản ghi thỏa điều kiện
AS
BEGIN
    SET NOCOUNT ON;
    -- Đếm tổng số bản ghi khớp điều kiện tìm kiếm
    SELECT @TotalRecords = COUNT(*)
    FROM dbo.SinhVien
    WHERE (@Keyword IS NULL OR hoTen LIKE N'%' + @Keyword + '%' OR msv LIKE '%' + @Keyword + '%');

    -- Lấy danh sách cắt trang theo OFFSET .. FETCH NEXT
    SELECT 
        sv.msv,
        sv.hoTen,
        sv.gioiTinh,
        sv.ngaySinh,
        sv.email,
        sv.diemTb,
        lh.tenLop,
        bm.tenMon
    FROM dbo.SinhVien sv
    LEFT JOIN dbo.LopHoc lh ON sv.maLop = lh.maLop
    LEFT JOIN dbo.BoMon bm ON lh.maBM = bm.maBM
    WHERE (@Keyword IS NULL OR sv.hoTen LIKE N'%' + @Keyword + '%' OR sv.msv LIKE '%' + @Keyword + '%')
    ORDER BY sv.msv ASC
    OFFSET (@PageIndex - 1) * @PageSize ROWS
    FETCH NEXT @PageSize ROWS ONLY;
END;
GO
