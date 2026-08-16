create database QlSinhVien
go
use QlSinhVien

insert dbo.SinhVien 
values ('MSV01', N'Phan Sy Tu', 1, '2005-08-24','phansytu02@gmail.com', 8.55, 'L0001');
insert dbo.SinhVien values
('MSV02', N'Nguyuen vna a', 0, '2005-08-24','phansytu03@gmail.com', 8.65, 'L0002');
insert dbo.LopHoc values 
('L0001', 'P01', 'CNTT1', 'BM001'),
('L0002', 'P02', 'CNTT2', 'BM001'),
('L0003', 'P03', 'CNTT3', 'BM002'),
('L0004', 'P04', 'CNTT4', 'BM003'),
('L0005', 'P05', 'CNTT5', 'BM004');
insert dbo.BoMon 
values ('BM001', 'Toan giai tich'),
 ('BM002', 'Tin van phong'),
 ('BM003', 'Tin co so'),
 ('BM004', 'hoc may');

 use QlSinhVien
select tenLop as 'Ten lop', chuyenNganh as 'chuyen nganh' from dbo.LopHoc where tenLop ='P01' and chuyenNganh = 'CNTT1'
insert into dbo.SinhVien (msv, hoTen, gioiTinh, ngaySinh)
values ('MSV03', 'Nguyen trang lang', 0, '2005-05-20')
select * from dbo.SinhVien, dbo.BoMon, dbo.LopHoc
select * from LopHoc
select * from BoMon
select * from SinhVien
update dbo.SinhVien set email = '123@gmail.com', diemTb = 9.08, maLop = 'L0001' where msv = 'MSV03'
select msv, hoTen, diemTb, tenLop, tenMon from dbo.SinhVien as sv, dbo.LopHoc as lh, dbo.BoMon where lh.maLop ='L0001'
select * from dbo.SinhVien as sv, dbo.BoMon as bm, dbo.LopHoc as lh where sv.maLop = 'L0001' and lh.maLop = 'L0001' and bm.maBM='BM001'
use QlSinhVien
insert into SinhVien values
('MSV04', N'Le Van C', 1, '2005-03-20', 'levanc@gmail.com', 6.95, 'L0004'),
('MSV05', N'Pham Thi D', 0, '2005-07-12', 'phamthid@gmail.com', 9.10, 'L0005'),
('MSV06', N'Hoang Van E', 1, '2005-01-30', 'hoangvane@gmail.com', 7.45, 'L0001'),
('MSV07', N'Vo Thi F', 0, '2005-11-05', 'vothif@gmail.com', 8.25, 'L0002'),
('MSV08', N'Dang Van G', 1, '2005-06-18', 'dangvang@gmail.com', 6.75, 'L0003'),
('MSV09', N'Bui Thi H', 0, '2005-09-22', 'buithih@gmail.com', 9.35, 'L0004'),
('MSV10', N'Nguyen Van I', 1, '2005-04-10', 'nguyenvani@gmail.com', 7.90, 'L0005'),
('MSV11', N'Pham Van K', 1, '2005-02-14', 'phamvank@gmail.com', 8.05, 'L0001'),
('MSV12', N'Nguyen Thi L', 0, '2005-12-01', 'nguyenthil@gmail.com', 8.75, 'L0002'),
('MSV13', N'Tran Van M', 1, '2005-05-25', 'tranvanm@gmail.com', 7.25, 'L0003'),
('MSV14', N'Le Thi N', 0, '2005-08-08', 'lethin@gmail.com', 9.00, 'L0004'),
('MSV15', N'Hoang Thi O', 0, '2005-10-28', 'hoangthio@gmail.com', 8.45, 'L0005');


select * from SinhVien where maLop in('L0001', 'L0003' )
--Tìm tất cả sinh viên có họ 'Nguyen' trong danh sách.
select * from SinhVien where hoTen like N'%Nguyen%'
select * from SinhVien  Order By diemTb asc --xep sap tang dan
--Hiển thị danh sách sinh viên sắp xếp theo điểm trung bình giảm dần (từ cao xuống thấp).
select * from SinhVien  Order By diemTb DESC --xep sap giam dan
--Lấy ra mã lớp, tên lớp và chuyên ngành của những lớp thuộc chuyên ngành 'CNTT1'.
select lh.maLop, lh.tenLop, lh.chuyenNganh  from LopHoc as lh where chuyenNganh ='CNTT1'
--Tìm các sinh viên thuộc một trong hai lớp: 'L0001' hoặc 'L0003'.
select * from SinhVien where maLop in('L0001', 'L0003')
select * from SinhVien where maLop ='L0001' or maLop = 'L0003' 
--Lấy danh sách sinh viên có điểm trung bình (diemTb) từ 8.0 trở lên.
select * from SinhVien where diemTb >= 8.0
--Lấy ra thông tin các sinh viên Nam (gioiTinh = 1) có sinh nhật trong năm 2005.
select * from SinhVien as sv where gioiTinh = 1 and ngaySinh > '2005-01-01'
--Hiển thị mã sinh viên, họ tên, điểm trung bình và tên lớp 
--(tenLop) tương ứng của từng sinh viên.
select sv.msv, sv.hoTen, sv.diemTb, lh.tenLop  from SinhVien as sv
JOIN LopHoc as lh on sv.maLop = lh.maLop
-- Lấy ra danh sách sinh viên (Mã SV, Họ tên, Tên lớp, Chuyên ngành)
-- thuộc bộ môn 'Toan giai tich' (BM001).
select sv.msv, sv.hoTen, lh.tenLop, lh.chuyenNganh, bm.tenMon from SinhVien as sv 
join LopHoc as lh on sv.maLop = lh.maLop
join BoMon as bm on bm.maBM ='BM001' and bm.maBM = lh.maBM
 --or
 select sv.msv, sv.hoTen, lh.tenLop, lh.chuyenNganh, bm.tenMon from SinhVien as sv 
join LopHoc as lh on sv.maLop = lh.maLop
join BoMon as bm on lh.maBM = bm.maBM
where bm.maBM = 'BM001'

--Hiển thị thông tin sinh viên đầy đủ (Mã SV, Họ tên, Điểm TB,
--Tên lớp, Tên môn) của những sinh viên thuộc lớp 'L0001'.
select sv.msv, sv.hoTen, sv.diemTb, lh.tenLop, bm.tenMon  from SinhVien as sv
join LopHoc as lh on sv.maLop = lh.maLop and lh.maLop = 'L0001'
join BoMon as bm on bm.maBM = lh.maBM 
--or
select sv.msv, sv.hoTen, sv.diemTb, lh.tenLop, bm.tenMon  from SinhVien as sv
join LopHoc as lh on sv.maLop = lh.maLop 
join BoMon as bm on bm.maBM = lh.maBM 
where lh.maLop = 'L0001'
-- dem so luong sinh vien hoc co ho mon toan giai tich (BM001)
select COUNT(*) as SlSV_BM001 from SinhVien sv 
join LopHoc lh on lh.maLop = sv.maLop
join BoMon bm on bm.maBM = lh.maBM
where bm.maBM = 'BM001'
--Cho biết danh sách các sinh viên nữ (gioiTinh = 0)
--kèm theo tên bộ môn mà họ đang học.
select sv.*, bm.tenMon from SinhVien sv 
join LopHoc lh on lh.maLop = sv.maLop
join BoMon bm on bm.maBM = lh.maBM
where sv.gioiTinh = 0
--lay ra sinh vien trong lop L0001
select sv.maLop, sv.hoTen, sv.diemTb from SinhVien sv
order by maLop asc

--lay ra tong so sinh vien co trong lop
select MaLop, count(*) as Sl from SinhVien
Group by maLop
order by maLop asc

--Tính điểm trung bình (AVG), 
--điểm cao nhất (MAX), và điểm thấp nhất (MIN) 
--của từng mã lớp (maLop).
select MaLop, AVG(diemTb) as Diemtrungbinh, max(diemTb) as MaxDiem
 , min(diemTb) as MinDiem from SinhVien
 Group By maLop
 -- Đếm tổng số lượng sinh viên theo từng giới tính (gioiTinh).
 select sv.gioiTinh, count(*) as sl from SinhVien sv
 group by gioiTinh
--Thống kê số lượng sinh viên sinh theo từng năm, thang (gợi ý: dùng hàm YEAR(ngaySinh)).
 select YEAR(ngaySinh) as nam, MONTH(ngaySinh) as thang, count(*) as sl from SinhVien sv
 group by Year(ngaySinh), MONTH(ngaySinh)

 --Đếm số lượng sinh viên của mỗi lớp, hiển thị gồm: maLop, tenLop và SoLuongSV.
 select sv.maLop, lh.tenLop, count(*) as SoLuongSV  from SinhVien sv
 join LopHoc lh on sv.maLop = lh.maLop
 group by sv.maLop, lh.tenLop
 -- 
 select sv.diemTb,bm.maBM, bm.tenMon from SinhVien sv 
   join LopHoc lh on lh.maLop = sv.maLop
  join BoMon bm on lh.maBM = bm.maBM

 -- Tính điểm trung bình của sinh viên theo từng bộ môn, 
  --hiển thị: maBM, tenMon, và DiemTrungBinh.
  select bm.maBM, bm.tenMon, avg(sv.diemTb) from SinhVien sv
  join LopHoc lh on lh.maLop = sv.maLop
  join BoMon bm on lh.maBM = bm.maBM
  group by bm.tenMon, bm.maBM

  --Thống kê số lượng sinh viên Nam và Nữ trong từng lớp 
  --(nhóm theo cả tenLop và gioiTinh).
  select lh.tenLop, sv.gioiTinh, count(*) as SoLuongSV from SinhVien sv
  join LopHoc lh on lh.maLop = sv.maLop
  group by lh.tenLop, sv.gioiTinh
  order by lh.tenLop asc
  
  -- Liệt kê các lớp (tenLop) có số lượng sinh viên
  -- từ 3 người trở lên.
  select lh.tenLop, count(*) from SinhVien sv
  join LopHoc lh on sv.maLop = lh.maLop
  group by lh.tenLop
  having count(*) >= 3

  --Tìm những bộ môn (tenMon) có điểm trung bình 
  -- chung của tất cả sinh viên đạt từ 8.0 trở lên.
  select bm.tenMon, avg(sv.diemTb) as diemtb  from SinhVien sv
  join LopHoc lh on lh.maLop = sv.maLop
  join BoMon bm on bm.maBM = lh.maBM
  group by bm.tenMon
  having avg(sv.diemTb) > 8.0
  --Hiển thị các lớp có điểm trung bình thấp nhất của sinh viên 
  --(MIN(diemTb)) lớn hơn hoặc bằng 7.0.
  select lh.tenLop, min(sv.diemTb) as diemtb  from SinhVien sv
  join LopHoc lh on lh.maLop = sv.maLop
  join BoMon bm on bm.maBM = lh.maBM
  group by lh.tenLop
  having min(sv.diemTb) >= 7.0
  --Tìm những lớp học có nhiều hơn 2 sinh viên Nữ (gioiTinh = 0).
  select gioiTinh, COUNT(*) from SinhVien
  where gioiTinh = 0
  group by gioiTinh
  having count(*) > 2
  -- Tìm tên lớp (tenLop) có điểm trung bình sinh viên cao nhất toàn trường.
  -- Liệt kê bộ môn (tenMon) đang có nhiều sinh viên theo học nhất.







