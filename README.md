# QlSinhVien - Cơ sở dữ liệu Quản lý Sinh viên

Cơ sở dữ liệu SQL Server dùng để quản lý thông tin sinh viên, lớp học và bộ môn, kèm theo các stored procedure, view và index phục vụ thao tác CRUD, tìm kiếm/phân trang nâng cao và báo cáo thống kê.

## Cài đặt

1. Mở script `.sql` trong SSMS hoặc Azure Data Studio.
2. Chạy toàn bộ script. Script sẽ:
   - Xóa database `QlSinhVien` nếu đã tồn tại và tạo lại từ đầu.
   - Tạo 3 bảng: `BoMon`, `LopHoc`, `SinhVien`.
   - Chèn dữ liệu mẫu cho cả 3 bảng.
   - Tạo 6 stored procedure phục vụ quản lý sinh viên và báo cáo.
   - Tạo 2 view phục vụ báo cáo, thống kê.
   - Tạo các index tối ưu JOIN, tìm kiếm và sắp xếp.

## Cấu trúc cơ sở dữ liệu

### Sơ đồ quan hệ

```
BoMon (1) ─────< (N) LopHoc (1) ──────< (N) SinhVien
```

Khi xóa một `BoMon` hoặc `LopHoc`, khóa ngoại tương ứng ở bảng con sẽ tự động được đặt về `NULL` (`ON DELETE SET NULL`).

### Bảng `BoMon` (Bộ môn)

| Cột     | Kiểu dữ liệu  | Ràng buộc                  | Mô tả              |
|---------|---------------|------------------------------|---------------------|
| id      | INT           | PRIMARY KEY, IDENTITY(1,1)   | Id bộ môn           |
| maBM    | VARCHAR(10)   | UNIQUE, NOT NULL             | Mã bộ môn           |
| tenMon  | NVARCHAR(50)  | NOT NULL                     | Tên môn/bộ môn      |

### Bảng `LopHoc` (Lớp học)

| Cột          | Kiểu dữ liệu  | Ràng buộc                                          | Mô tả                    |
|--------------|---------------|-------------------------------------------------------|---------------------------|
| id           | INT           | PRIMARY KEY, IDENTITY(1,1)                             | Id lớp học                |
| maLop        | VARCHAR(10)   | UNIQUE, NOT NULL                                       | Mã lớp học                |
| tenLop       | VARCHAR(10)   | NOT NULL                                               | Tên lớp                   |
| chuyenNganh  | NVARCHAR(50)  |                                                         | Chuyên ngành               |
| boMonId      | INT           | FOREIGN KEY → BoMon(id), ON DELETE SET NULL            | Id bộ môn quản lý lớp     |

### Bảng `SinhVien` (Sinh viên)

| Cột       | Kiểu dữ liệu   | Ràng buộc                                          | Mô tả                                  |
|-----------|----------------|--------------------------------------------------------|------------------------------------------|
| id        | INT            | PRIMARY KEY, IDENTITY(1,1)                              | Id sinh viên                             |
| msv       | VARCHAR(10)    | UNIQUE, NOT NULL                                        | Mã số sinh viên                          |
| hoTen     | NVARCHAR(50)   | NOT NULL                                                | Họ và tên                                |
| gioiTinh  | BIT            |                                                          | Giới tính (1: Nam, 0: Nữ)                |
| ngaySinh  | DATE           |                                                          | Ngày sinh                                |
| email     | VARCHAR(100)   |                                                          | Địa chỉ email                            |
| diemTb    | FLOAT          |                                                          | Điểm trung bình                          |
| lopHocId  | INT            | FOREIGN KEY → LopHoc(id), ON DELETE SET NULL            | Id lớp học của sinh viên                 |

## Dữ liệu mẫu

- **BoMon:** 4 bản ghi (Toán giải tích, Tin văn phòng, Tin cơ sở, Học máy).
- **LopHoc:** 5 bản ghi (L0001 - L0005), mỗi lớp gắn với một bộ môn.
- **SinhVien:** 15 bản ghi (MSV01 - MSV15), phần lớn có đầy đủ email, điểm trung bình và lớp học (riêng MSV03 ban đầu không có email/điểm/lớp, sau đó được cập nhật bằng lệnh `UPDATE`).

## Stored Procedures

| Tên procedure                 | Chức năng                                                                       |
|--------------------------------|------------------------------------------------------------------------------------|
| `sp_SinhVien_Create`           | Thêm mới một sinh viên, kiểm tra trùng MSV và `lopHocId` hợp lệ                    |
| `sp_SinhVien_GetById`          | Lấy thông tin chi tiết một sinh viên (kèm tên lớp, chuyên ngành, tên bộ môn) theo `id` |
| `sp_SinhVien_Update`           | Cập nhật thông tin sinh viên theo `id`                                             |
| `sp_SinhVien_Delete`           | Xóa sinh viên theo `id`                                                            |
| `sp_SinhVien_GetPagedAdvanced` | Tìm kiếm, lọc theo từ khóa/lớp/bộ môn/khoảng điểm và phân trang danh sách sinh viên |
| `sp_Dashboard_GetSummaryStats` | Lấy số liệu tổng quan (tổng sinh viên, tổng lớp, tổng bộ môn, điểm TB toàn trường, số sinh viên giỏi) cho dashboard |

### Chi tiết tham số

**`sp_SinhVien_Create`**
```sql
@msv VARCHAR(10),
@hoTen NVARCHAR(50),
@gioiTinh BIT,
@ngaySinh DATE,
@email VARCHAR(100) = NULL,
@diemTb FLOAT = NULL,
@lopHocId INT = NULL
```
- Báo lỗi nếu `msv` đã tồn tại.
- Báo lỗi nếu `lopHocId` được truyền vào nhưng không tồn tại trong bảng `LopHoc`.

**`sp_SinhVien_GetById`**
```sql
@id INT
```
- Trả về thông tin sinh viên kèm `tenLop`, `chuyenNganh` (từ `LopHoc`), `boMonId` và `tenMon` (từ `BoMon`) thông qua `LEFT JOIN`.

**`sp_SinhVien_Update`**
```sql
@id INT,
@hoTen NVARCHAR(50),
@gioiTinh BIT,
@ngaySinh DATE,
@email VARCHAR(100),
@diemTb FLOAT,
@lopHocId INT
```
- Báo lỗi nếu không tìm thấy sinh viên có `id` tương ứng.
- Báo lỗi nếu `lopHocId` được truyền vào nhưng không tồn tại trong bảng `LopHoc`.

**`sp_SinhVien_Delete`**
```sql
@id INT
```
- Báo lỗi nếu không tìm thấy sinh viên cần xóa.

**`sp_SinhVien_GetPagedAdvanced`**
```sql
@PageIndex INT = 1                 -- số trang, bắt đầu từ 1
@PageSize INT = 10                 -- số dòng mỗi trang
@Keyword NVARCHAR(50) = NULL       -- tìm theo họ tên hoặc MSV
@LopHocId INT = NULL               -- lọc theo lớp học
@BoMonId INT = NULL                -- lọc theo bộ môn (qua lớp học)
@MinDiem FLOAT = NULL              -- điểm trung bình tối thiểu
@MaxDiem FLOAT = NULL              -- điểm trung bình tối đa
@TotalRecords INT OUTPUT           -- tổng số bản ghi khớp điều kiện
```
- Sử dụng `OFFSET ... FETCH NEXT` để phân trang, sắp xếp theo `id` giảm dần.
- Trả về danh sách kèm `tenLop` (mặc định `N'Chưa xếp lớp'` nếu chưa có lớp) và `tenMon` (mặc định `N'N/A'` nếu chưa có bộ môn).

**`sp_Dashboard_GetSummaryStats`**
- Không có tham số đầu vào.
- Trả về một dòng gồm: `TongSoSinhVien`, `TongSoLop`, `TongSoBoMon`, `DiemTrungBinhToanTruong` (làm tròn 2 chữ số), `SoSinhVienGioi` (số sinh viên có `diemTb >= 8.0`).

## Views

| Tên view                         | Chức năng                                                                                     |
|-----------------------------------|--------------------------------------------------------------------------------------------------|
| `vw_BaoCao_ChiTietSinhVien`       | Báo cáo chi tiết từng sinh viên: giới tính dạng chữ, tuổi tính từ `ngaySinh`, xếp loại học lực theo `diemTb`, thông tin lớp và bộ môn |
| `vw_BaoCao_ThongKeTheoLop`        | Thống kê theo từng lớp: tổng số sinh viên, số nam/nữ, điểm trung bình/cao nhất/thấp nhất của lớp |

### `vw_BaoCao_ChiTietSinhVien`
Các cột đáng chú ý:
- `GioiTinhText`: `N'Nam'` hoặc `N'Nữ'`.
- `Tuoi`: tuổi tính đến thời điểm hiện tại (`GETDATE()`).
- `XepLoai`: `Xuất sắc` (≥9.0), `Giỏi` (≥8.0), `Khá` (≥6.5), `Trung bình` (≥5.0), `Yếu` (có điểm nhưng <5.0), hoặc `Chưa có điểm`.
- Các trường thiếu dữ liệu (email, lớp, bộ môn...) được thay bằng giá trị mặc định như `N'N/A'` hoặc `N'Chưa xếp lớp'`.

### `vw_BaoCao_ThongKeTheoLop`
- Gom nhóm theo từng lớp (`GROUP BY`), tính `COUNT`, `SUM` (theo giới tính), `AVG`, `MAX`, `MIN` trên `diemTb`.
- Lớp chưa có sinh viên vẫn hiển thị nhờ `LEFT OUTER JOIN`.

## Index

| Tên index                     | Bảng / Cột                              | Mục đích                                                  |
|--------------------------------|-------------------------------------------|--------------------------------------------------------------|
| `IX_LopHoc_boMonId`            | `LopHoc(boMonId)`                          | Tối ưu JOIN giữa `LopHoc` và `BoMon`                          |
| `IX_SinhVien_lopHocId`         | `SinhVien(lopHocId)`                       | Tối ưu JOIN giữa `SinhVien` và `LopHoc`                       |
| `IX_SinhVien_hoTen`            | `SinhVien(hoTen)`                          | Tối ưu tìm kiếm theo tên (`WHERE`, `ORDER BY`)                |
| `IX_SinhVien_diemTb`           | `SinhVien(diemTb DESC) INCLUDE(hoTen, msv, lopHocId)` | Covering index cho các truy vấn báo cáo/sắp xếp theo điểm số |

## Ví dụ sử dụng

**Thêm sinh viên mới:**
```sql
EXEC sp_SinhVien_Create
    @msv = 'MSV16',
    @hoTen = N'Trần Văn P',
    @gioiTinh = 1,
    @ngaySinh = '2005-09-01',
    @email = 'tranvanp@gmail.com',
    @diemTb = 8.10,
    @lopHocId = 2;
```

**Lấy chi tiết một sinh viên:**
```sql
EXEC sp_SinhVien_GetById @id = 1;
```

**Cập nhật thông tin sinh viên:**
```sql
EXEC sp_SinhVien_Update
    @id = 1,
    @hoTen = N'Phan Sỹ Tự',
    @gioiTinh = 1,
    @ngaySinh = '2005-08-24',
    @email = 'phansytu02@gmail.com',
    @diemTb = 9.00,
    @lopHocId = 1;
```

**Xóa sinh viên:**
```sql
EXEC sp_SinhVien_Delete @id = 16;
```

**Tìm kiếm, lọc và phân trang nâng cao:**
```sql
DECLARE @Total INT;
EXEC sp_SinhVien_GetPagedAdvanced
    @PageIndex = 1,
    @PageSize = 5,
    @Keyword = N'Nguyễn',
    @LopHocId = NULL,
    @BoMonId = NULL,
    @MinDiem = 7.0,
    @MaxDiem = NULL,
    @TotalRecords = @Total OUTPUT;
SELECT @Total AS TongSoBanGhi;
```

**Lấy số liệu tổng quan cho dashboard:**
```sql
EXEC sp_Dashboard_GetSummaryStats;
```

**Xem báo cáo chi tiết sinh viên:**
```sql
SELECT * FROM dbo.vw_BaoCao_ChiTietSinhVien
ORDER BY DiemTB DESC;
```

**Xem thống kê theo lớp:**
```sql
SELECT * FROM dbo.vw_BaoCao_ThongKeTheoLop
ORDER BY DiemTrungBinhLop DESC;
```
