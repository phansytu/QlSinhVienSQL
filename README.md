# QlSinhVien - Cơ sở dữ liệu Quản lý Sinh viên

Cơ sở dữ liệu SQL Server dùng để quản lý thông tin sinh viên, lớp học và bộ môn, kèm theo các stored procedure phục vụ thao tác CRUD và tìm kiếm/phân trang.

## Cài đặt

1. Mở script `.sql` trong SSMS hoặc Azure Data Studio.
2. Chạy toàn bộ script. Script sẽ:
   - Xóa database `QlSinhVien` nếu đã tồn tại và tạo lại từ đầu.
   - Tạo 3 bảng: `BoMon`, `LopHoc`, `SinhVien`.
   - Chèn dữ liệu mẫu cho cả 3 bảng.
   - Tạo 5 stored procedure phục vụ quản lý sinh viên.

> **Lưu ý:** Script có lệnh `DROP DATABASE QlSinhVien`, vì vậy nếu database này đã tồn tại và có dữ liệu quan trọng, hãy sao lưu trước khi chạy.

## Cấu trúc cơ sở dữ liệu

### Sơ đồ quan hệ

```
BoMon (1) ──────< (N) LopHoc (1) ──────< (N) SinhVien
```

### Bảng `BoMon` (Bộ môn)

| Cột     | Kiểu dữ liệu  | Ràng buộc        | Mô tả              |
|---------|---------------|-------------------|---------------------|
| maBM    | VARCHAR(10)   | PRIMARY KEY       | Mã bộ môn           |
| tenMon  | NVARCHAR(50)  | NOT NULL          | Tên môn/bộ môn      |

### Bảng `LopHoc` (Lớp học)

| Cột          | Kiểu dữ liệu  | Ràng buộc                              | Mô tả                    |
|--------------|---------------|------------------------------------------|---------------------------|
| maLop        | VARCHAR(10)   | PRIMARY KEY                              | Mã lớp học                |
| tenLop       | VARCHAR(10)   |                                           | Tên lớp                   |
| chuyenNganh  | VARCHAR(50)   |                                           | Chuyên ngành               |
| maBM         | VARCHAR(10)   | FOREIGN KEY → BoMon(maBM)                | Mã bộ môn quản lý lớp     |

### Bảng `SinhVien` (Sinh viên)

| Cột       | Kiểu dữ liệu   | Ràng buộc                              | Mô tả                                  |
|-----------|----------------|------------------------------------------|------------------------------------------|
| msv       | VARCHAR(10)    | PRIMARY KEY                              | Mã số sinh viên                          |
| hoTen     | NVARCHAR(50)   | NOT NULL                                 | Họ và tên                                |
| gioiTinh  | BIT            |                                           | Giới tính (1: Nam, 0: Nữ)                |
| ngaySinh  | DATE           |                                           | Ngày sinh                                |
| email     | VARCHAR(100)   |                                           | Địa chỉ email                            |
| diemTb    | FLOAT          |                                           | Điểm trung bình                          |
| maLop     | VARCHAR(10)    | FOREIGN KEY → LopHoc(maLop)              | Mã lớp học của sinh viên                 |

## Dữ liệu mẫu

- **BoMon:** 4 bản ghi (Toán giải tích, Tin văn phòng, Tin cơ sở, Học máy)
- **LopHoc:** 5 bản ghi (L0001 - L0005), mỗi lớp gắn với một bộ môn
- **SinhVien:** 15 bản ghi (MSV01 - MSV15), phần lớn có đầy đủ email, điểm trung bình và lớp học

Riêng sinh viên `MSV03` ban đầu được chèn với `email`, `diemTb`, `maLop` là `NULL`, sau đó được cập nhật bằng lệnh `UPDATE` với `email = '123@gmail.com'`, `diemTb = 9.08`, `maLop = 'L0001'`.

## Stored Procedures

| Tên procedure            | Chức năng                                                       |
|---------------------------|-------------------------------------------------------------------|
| `sp_SinhVien_Create`      | Thêm mới một sinh viên, kiểm tra trùng MSV và mã lớp hợp lệ       |
| `sp_SinhVien_GetById`     | Lấy thông tin chi tiết một sinh viên (kèm tên lớp, chuyên ngành, tên bộ môn) theo MSV |
| `sp_SinhVien_Update`      | Cập nhật thông tin sinh viên theo MSV                             |
| `sp_SinhVien_Delete`      | Xóa sinh viên theo MSV                                             |
| `sp_SinhVien_GetPaged`    | Tìm kiếm và phân trang danh sách sinh viên theo tên hoặc MSV       |

### Chi tiết tham số

**`sp_SinhVien_Create`**
```sql
@msv VARCHAR(10)             -- bắt buộc
@hoTen NVARCHAR(50)          -- bắt buộc
@gioiTinh BIT                -- bắt buộc
@ngaySinh DATE                -- bắt buộc
@email VARCHAR(100) = NULL    -- tùy chọn
@diemTb FLOAT = NULL          -- tùy chọn
@maLop VARCHAR(10) = NULL     -- tùy chọn
```
- Báo lỗi nếu `msv` đã tồn tại.
- Báo lỗi nếu `maLop` được truyền vào nhưng không tồn tại trong bảng `LopHoc`.

**`sp_SinhVien_GetById`**
```sql
@msv VARCHAR(10)
```
- Trả về thông tin sinh viên kèm `tenLop`, `chuyenNganh` (từ `LopHoc`) và `tenMon` (từ `BoMon`) thông qua `LEFT JOIN`.

**`sp_SinhVien_Update`**
```sql
@msv VARCHAR(10)
@hoTen NVARCHAR(50)
@gioiTinh BIT
@ngaySinh DATE
@email VARCHAR(100)
@diemTb FLOAT
@maLop VARCHAR(10)
```
- Báo lỗi nếu không tìm thấy sinh viên hoặc mã lớp không hợp lệ.

**`sp_SinhVien_Delete`**
```sql
@msv VARCHAR(10)
```
- Báo lỗi nếu không tìm thấy sinh viên cần xóa.

**`sp_SinhVien_GetPaged`**
```sql
@PageIndex INT = 1                 -- số trang, bắt đầu từ 1
@PageSize INT = 5                  -- số dòng mỗi trang
@Keyword NVARCHAR(50) = NULL       -- tìm theo họ tên hoặc MSV
@TotalRecords INT OUTPUT           -- tổng số bản ghi khớp điều kiện
```
- Sử dụng `OFFSET ... FETCH NEXT` để phân trang.
- Trả về danh sách kèm `tenLop` và `tenMon`.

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
    @maLop = 'L0002';
```

**Lấy chi tiết một sinh viên:**
```sql
EXEC sp_SinhVien_GetById @msv = 'MSV01';
```

**Cập nhật thông tin sinh viên:**
```sql
EXEC sp_SinhVien_Update 
    @msv = 'MSV01', 
    @hoTen = N'Phan Sỹ Tự', 
    @gioiTinh = 1, 
    @ngaySinh = '2005-08-24', 
    @email = 'phansytu02@gmail.com', 
    @diemTb = 9.00, 
    @maLop = 'L0001';
```

**Xóa sinh viên:**
```sql
EXEC sp_SinhVien_Delete @msv = 'MSV16';
```

**Tìm kiếm và phân trang:**
```sql
DECLARE @Total INT;
EXEC sp_SinhVien_GetPaged 
    @PageIndex = 1, 
    @PageSize = 5, 
    @Keyword = N'Nguyễn', 
    @TotalRecords = @Total OUTPUT;
SELECT @Total AS TongSoBanGhi;
```
