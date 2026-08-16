-- 1/ T?o DB + S? d?ng DB
	Create Database DBMau
	Go
	Use DbMau
	Go
	
-- 2/ T?o các table + Khoá chính
	Create Table THAMGIADT
	(
		MAGV nchar(3),
		MADT nchar(4),
		STT int,
		PHUCAP float,
		KETQUA nvarchar(10),
		Primary Key (MAGV,MADT,STT)
	)
	go
	
	Create Table KHOA
	(
		MAKHOA nchar (4),
		TENKHOA nvarchar (50),
		NAMTL int,
		PHONG char(3),
		DIENTHOAI char(10),
		TRUONGKHOA nchar(3),
		NGAYNHANCHUC datetime,
		primary key (MAKHOA)
	)
	go
	
	create table BOMON
	(
		MABM nchar(4),
		TENBM nchar (50),
		PHONG char(3),
		DIENTHOAI char(11),
		TRUONGBM nchar(3),
		MAKHOA nchar (4),
		NGAYNHANCHUC date,
		primary key (MABM)
	)
	go
	
	create table CONGVIEC 
	(
		MADT nchar(4),
		SOTT int,
		TENCV nvarchar(50),
		NGAYBD datetime,
		NGAYKT datetime,
		primary key (MADT,SOTT)
	)
	go
	
	create table DETAI
	(
		MADT nchar(4),
		TENDT nvarchar(50),
		CAPQL nchar(20),
		KINHPHI float,
		NGAYBD date,
		NGAYKT date,
		MACD nchar(4),
		GVCNDT nchar(3),
		primary key (MADT)
	)
	go
	create table CHUDE
	(
		MACD nchar(4),
		TENCD nvarchar(30),
		primary key (MACD)
	)
	go
	
	create table GIAOVIEN
	(
		MAGV nchar(3),
		HOTEN nvarchar(50),
		LUONG float,
		PHAI nchar(3),
		NGSINH date,
		DIACHI nchar(50),
		GVQLCM nchar(3),
		MABM nchar(4),
		primary key (MAGV)
	)
	go
	
	create table NGUOITHAN
	(
		MAGV nchar(3),
		TEN nchar(12),
		NGSINH datetime,
		PHAI nchar(3),
		primary key (MAGV,TEN)
	)
	go
	
	create table GV_DT
	(
		MAGV nchar(3),
		DIENTHOAI char (10),
		primary key (MAGV,DIENTHOAI)
	)
	go
	
-- 3/ T?o khoá ngo?i
--T?o khoá ngo?i ? b?ng THAMGIADT
	Alter table THAMGIADT
		add constraint FK_HG1_MADT
		foreign key (MADT, STT)
		references CONGVIEC(MADT,SOTT)
		go
		
--T?o khóa ngo?i ? b?ng CONGVIEC
	Alter table CONGVIEC
		add constraint FK_HG2_MADT
		foreign key (MADT)
		references DETAI(MADT)
		go
		
--T?o khóa ngo?i ? b?ng DETAI
	Alter table DETAI
		add constraint FK_HG3_MACD
		foreign key (MACD)
		references CHUDE(MACD)
		go
		
--T?o khóa ngo?i ? b?ng DETAI
	Alter table DETAI
		add constraint FK_HG4_GVCNDT
		foreign key (GVCNDT)
		references GIAOVIEN(MAGV)
		go
		
--T?o khóa ngo?i ? b?ng THAMGIADT
	Alter table THAMGIADT
		add constraint FK_HG5_MAGV
		foreign key (MAGV)
		references GIAOVIEN(MAGV)
		go
		
--T?o khóa ngo?i ? b?ng GIAOVIEN
	Alter table GIAOVIEN
		add constraint FK_HG6_GVQLCM
		foreign key (GVQLCM)
		references GIAOVIEN(MAGV)
		go
			
--T?o khóa ngo?i ? b?ng KHOA
	Alter table KHOA
		add constraint FK_HG7_TRUONGKHOA
		foreign key (TRUONGKHOA)
		references GIAOVIEN(MAGV)
		go
		
--T?o khóa ngo?i ? b?ng NGUOITHAN
	Alter table NGUOITHAN
		add constraint FK_HG8_MAGV
		foreign key (MAGV)
		references GIAOVIEN(MAGV)
		go
		
--T?o khóa ngo?i ? b?ng GIAOVIEN
	Alter table GIAOVIEN
		add constraint FK_HG9_MABM
		foreign key (MABM)
		references BOMON(MABM)
		go
		
--T?o khóa ngo?i ? b?ng BOMON
	Alter table BOMON
		add constraint FK_HG10_MAKHOA
		foreign key (MAKHOA)
		references KHOA(MAKHOA)
		go
		
--T?o khóa ngo?i ? b?ng BOMON
	Alter table BOMON
		add constraint FK_HG11_TRUONGBM
		foreign key (TRUONGBM)
		references GIAOVIEN(MAGV)
		go
		
--T?o khóa ngo?i ? b?ng GV_DT
	Alter table GV_DT
		add constraint FK_HG12_MAGV
		foreign key (MAGV)
		references GIAOVIEN(MAGV)
		go
		
-- 4/ Nh?p data
--Nh?p data cho b?ng CHUDE
	Insert Into CHUDE(MACD,TENCD)
	values ('NCPT', N'Nghiên c?u phát tri?n')
	Insert Into CHUDE(MACD,TENCD)
	values ('QLGD', N'Qu?n lý giáo d?c')
	Insert Into CHUDE(MACD,TENCD)
	values ('UDCN', N'?ng d?ng công ngh?')
	go
	
--Nh?p data cho b?ng GIAOVIEN
	Insert Into GIAOVIEN(MAGV,HOTEN,LUONG,PHAI,NGSINH,DIACHI)
	values ('001',N'Nguy?n Hoài An',2000.0,N'Nam','1973-02-15',N'25/3 L?c Long Quân, Q.10,TP HCM')
	Insert Into GIAOVIEN(MAGV,HOTEN,LUONG,PHAI,NGSINH,DIACHI)
	values ('002',N'Tr?n Trà H??ng',2500.0,N'N?','1960-06-20',N'125 Tr?n H?ng ??o, Q.1, TP HCM')
	Insert Into GIAOVIEN(MAGV,HOTEN,LUONG,PHAI,NGSINH,DIACHI,GVQLCM)
	values ('003',N'Nguy?n Ng?c Ánh',2200.0,N'N?','1975-05-11',N'12/21 Võ V?n Ngân Th? ??c, TP HCM',N'002')
	Insert Into GIAOVIEN(MAGV,HOTEN,LUONG,PHAI,NGSINH,DIACHI)
	values ('004',N'Tr??ng Nam S?n',2300.0,N'Nam','1959-06-20',N'215 Lý Th??ng Ki?t,TP Biên Hòa')
	Insert Into GIAOVIEN(MAGV,HOTEN,LUONG,PHAI,NGSINH,DIACHI)
	values ('005',N'Lý Hoàng Hà',2500.0,N'Nam','1954-10-23',N'22/5 Nguy?n Xí, Q.Bình Th?nh, TP HCM')
	Insert Into GIAOVIEN(MAGV,HOTEN,LUONG,PHAI,NGSINH,DIACHI,GVQLCM)
	values ('006',N'Tr?n B?ch Tuy?t',1500.0,N'N?','1980-05-20',N'127 Hùng V??ng, TP M? Tho',N'004')
	Insert Into GIAOVIEN(MAGV,HOTEN,LUONG,PHAI,NGSINH,DIACHI)
	values ('007',N'Nguy?n An Trung',2100.0,N'Nam','1976-06-05',N'234 3/2, TP Biên Hòa')
	Insert Into GIAOVIEN(MAGV,HOTEN,LUONG,PHAI,NGSINH,DIACHI,GVQLCM)
	values ('008',N'Tr?n Trung Hi?u',1800.0,N'Nam','1977-08-06',N'22/11 Lý Th??ng Ki?t,TP M? Tho',N'007')
	Insert Into GIAOVIEN(MAGV,HOTEN,LUONG,PHAI,NGSINH,DIACHI,GVQLCM)
	values ('009',N'Tr?n Hoàng nam',2000.0,N'Nam','1975-11-22',N'234 Tr?n Não,An Phú, TP HCM',N'001')
	Insert Into GIAOVIEN(MAGV,HOTEN,LUONG,PHAI,NGSINH,DIACHI,GVQLCM)
	values ('010',N'Ph?m Nam Thanh',1500.0,N'Nam','1980-12-12',N'221 Hùng V??ng,Q.5, TP HCM',N'007')
	go
	
--Nh?p data cho b?ng DETAI
	Insert Into DETAI(MADT,TENDT,CAPQL,KINHPHI,NGAYBD,NGAYKT,MACD,GVCNDT)
	values ('001',N'HTTT qu?n lý các tr??ng ?H',N'?HQG',20.0,'2007-10-20','2008-10-20',N'QLGD','002')
	Insert Into DETAI(MADT,TENDT,CAPQL,KINHPHI,NGAYBD,NGAYKT,MACD,GVCNDT)
	values ('002',N'HTTT qu?n lý giáo v? cho m?t Khoa',N'Tr??ng',20.0,'2000-10-12','2001-10-12',N'QLGD','002')
	Insert Into DETAI(MADT,TENDT,CAPQL,KINHPHI,NGAYBD,NGAYKT,MACD,GVCNDT)
	values ('003',N'Nghiên c?u ch? t?o s?i Nanô Platin',N'?HQG',300.0,'2008-05-15','2010-05-15',N'NCPT','005')
	Insert Into DETAI(MADT,TENDT,CAPQL,KINHPHI,NGAYBD,NGAYKT,MACD,GVCNDT)
	values ('004',N'T?o v?t li?u sinh h?c b?ng màng ?i ng??i',N'Nhà n??c',100.0,'2007-01-01','2009-12-31',N'NCPT','004')
	Insert Into DETAI(MADT,TENDT,CAPQL,KINHPHI,NGAYBD,NGAYKT,MACD,GVCNDT)
	values ('005',N'?ng d?ng hóa h?c xanh',N'Tr??ng',200.0,'2003-10-10','2004-12-10',N'UDCN','007')
	Insert Into DETAI(MADT,TENDT,CAPQL,KINHPHI,NGAYBD,NGAYKT,MACD,GVCNDT)
	values ('006',N'Nghiên c?u t? bào g?c',N'Nhà n??c',4000.0,'2006-10-12','2009-10-12',N'NCPT','004')
	Insert Into DETAI(MADT,TENDT,CAPQL,KINHPHI,NGAYBD,NGAYKT,MACD,GVCNDT)
	values ('007',N'HTTT qu?n lý th? vi?n ? các tr??ng ?H',N'Tr??ng',20.0,'2009-05-10','2010-05-10',N'QLGD','001')
	go
	
--Nh?p data cho b?ng CONGVIEC
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('001',1,N'Kh?i t?o và L?p k? ho?ch','2007-10-20','2008-12-20')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('001',2,N'Xác ??nh yêu c?u','2008-12-21','2008-03-21')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('001',3,N'Phân tích h? th?ng','2008-03-22','2008-05-22')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('001',4,N'Thi?t k? h? th?ng','2008-05-23','2008-06-23')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('001',5,N'Cài ??t th? nghi?m','2008-06-24','2008-10-20')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('002',1,N'Kh?i t?o và l?p k? ho?ch','2009-05-10','2009-07-10')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('002',2,N'Xác ??nh yêu c?u','2009-07-11','2009-10-11')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('002',3,N'Phân tích h? th?ng','2009-10-12','2009-12-20')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('002',4,N'Thi?t k? h? th?ng','2009-12-21','2010-03-22')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('002',5,N'Cài ??t th? nghi?m','2010-03-23','2010-05-10')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('006',1,N'L?y m?u','2006-10-20','2007-02-20')
	Insert Into CONGVIEC(MADT,SOTT,TENCV,NGAYBD,NGAYKT)
	values ('006',2,N'Nuôi c?y','2007-02-21','2008-09-21')
	go
	
--Nh?p data cho b?ng THAMGIADT
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP)
	values ('001','002',1,0.0)
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP)
	values ('001','002',2,2.0)
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP,KETQUA)
	values ('002','001',4,2.0,N'??t')
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP,KETQUA)
	values ('003','001',1,1.0,N'??t')
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP,KETQUA)
	values ('003','001',2,0.0,N'??t')
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP,KETQUA)
	values ('003','001',4,1.0,N'??t')
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP)
	values ('003','002',2,0.0)
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP,KETQUA)
	values ('004','006',1,0.0,N'??t')
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP,KETQUA)
	values ('004','006',2,1.0,N'??t')
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP,KETQUA)
	values ('006','006',2,1.5,N'??t')
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP)
	values ('009','002',3,0.5)
	Insert Into THAMGIADT(MAGV,MADT,STT,PHUCAP)
	values ('009','002',4,1.5)
	go
	
--Nh?p data cho b?ng KHOA
	Insert Into KHOA(MAKHOA,TENKHOA,NAMTL,PHONG,DIENTHOAI,TRUONGKHOA,NGAYNHANCHUC)
	values (N'CNTT',N'Công ngh? thông tin',1995,'B11','0838123456','002','2005-02-20')
	Insert Into KHOA(MAKHOA,TENKHOA,NAMTL,PHONG,DIENTHOAI,TRUONGKHOA,NGAYNHANCHUC)
	values (N'HH',N'Hóa h?c',1980,'B41','0838456456','007','2001-10-15')
	Insert Into KHOA(MAKHOA,TENKHOA,NAMTL,PHONG,DIENTHOAI,TRUONGKHOA,NGAYNHANCHUC)
	values (N'SH',N'Sinh h?c',1980,'B31','0838454545','004','2000-10-11')
	Insert Into KHOA(MAKHOA,TENKHOA,NAMTL,PHONG,DIENTHOAI,TRUONGKHOA,NGAYNHANCHUC)
	values (N'VL',N'V?t lý',1976,'B21','0838223223','005','2003-09-18')
	go
	
--Nh?p data cho b?ng NGUOITHAN
	Insert Into NGUOITHAN(MAGV,TEN,NGSINH,PHAI)
	values ('001',N'Hùng','1990-01-14',N'Nam')
	Insert Into NGUOITHAN(MAGV,TEN,NGSINH,PHAI)
	values ('001',N'Th?y','1994-12-08',N'N?')
	Insert Into NGUOITHAN(MAGV,TEN,NGSINH,PHAI)
	values ('003',N'Hà','1998-09-03',N'N?')
	Insert Into NGUOITHAN(MAGV,TEN,NGSINH,PHAI)
	values ('003',N'Thu','1998-09-03',N'N?')
	Insert Into NGUOITHAN(MAGV,TEN,NGSINH,PHAI)
	values ('007',N'Mai','2003-03-26',N'N?')
	Insert Into NGUOITHAN(MAGV,TEN,NGSINH,PHAI)
	values ('007',N'Vy','2000-02-14',N'N?')
	Insert Into NGUOITHAN(MAGV,TEN,NGSINH,PHAI)
	values ('008',N'Nam','1991-05-06',N'Nam')
	Insert Into NGUOITHAN(MAGV,TEN,NGSINH,PHAI)
	values ('009',N'An','1996-08-19',N'Nam')
	Insert Into NGUOITHAN(MAGV,TEN,NGSINH,PHAI)
	values ('010',N'Nguy?t','2006-01-14',N'N?')
	go
	
--Nh?p data cho b?ng GV_DT
	Insert Into GV_DT(MAGV,DIENTHOAI)
	values ('001','0838912112')
	Insert Into GV_DT(MAGV,DIENTHOAI)
	values ('001','0903123123')
	Insert Into GV_DT(MAGV,DIENTHOAI)
	values ('002','0913454545')
	Insert Into GV_DT(MAGV,DIENTHOAI)
	values ('003','0838121212')
	Insert Into GV_DT(MAGV,DIENTHOAI)
	values ('003','0903656565')
	Insert Into GV_DT(MAGV,DIENTHOAI)
	values ('003','0937125125')
	Insert Into GV_DT(MAGV,DIENTHOAI)
	values ('006','0937888888')
	Insert Into GV_DT(MAGV,DIENTHOAI)
	values ('008','0653717171')
	Insert Into GV_DT(MAGV,DIENTHOAI)
	values ('008','0913232323')
	go
	
--Nh?p data cho b?ng BOMON
	Insert Into BOMON(MABM,TENBM,PHONG,DIENTHOAI,MAKHOA)
	values (N'CNTT',N'Công ngh? tri th?c','B15','0838126126',N'CNTT')
	Insert Into BOMON(MABM,TENBM,PHONG,DIENTHOAI,MAKHOA)
	values (N'HHC',N'Hóa h?u c?','B44','0838222222',N'HH')
	Insert Into BOMON(MABM,TENBM,PHONG,DIENTHOAI,MAKHOA)
	values (N'HL',N'Hóa Lý','B42','0838878787',N'HH')
	Insert Into BOMON(MABM,TENBM,PHONG,DIENTHOAI,TRUONGBM,MAKHOA,NGAYNHANCHUC)
	values (N'HPT',N'Hóa phân tích','B43','0838777777','007',N'HH','2007-10-15')
	Insert Into BOMON(MABM,TENBM,PHONG,DIENTHOAI,TRUONGBM,MAKHOA,NGAYNHANCHUC)
	values (N'HTTT',N'H? th?ng thông tin','B13','0838125125','002',N'CNTT','2004-09-20')
	Insert Into BOMON(MABM,TENBM,PHONG,DIENTHOAI,TRUONGBM,MAKHOA,NGAYNHANCHUC)
	values (N'MMT',N'M?ng máy tính','B16','0838676767','001',N'CNTT','2005-05-15')
	Insert Into BOMON(MABM,TENBM,PHONG,DIENTHOAI,MAKHOA)
	values (N'SH',N'Sinh hóa','B33','0838898989',N'SH')
	Insert Into BOMON(MABM,TENBM,PHONG,DIENTHOAI,MAKHOA)
	values (N'VL?T',N'V?t lý ?i?n t?','B23','0838234234',N'VL')
	Insert Into BOMON(MABM,TENBM,PHONG,DIENTHOAI,TRUONGBM,MAKHOA,NGAYNHANCHUC)
	values (N'VLUD',N'V?t lý ?ng d?ng','B24','0838454545','005',N'VL','2006-02-18')
	Insert Into BOMON(MABM,TENBM,PHONG,DIENTHOAI,TRUONGBM,MAKHOA,NGAYNHANCHUC)
	values (N'VS',N'Vi Sinh','B32','0838909090','004',N'SH','2007-01-01')
	go
	
--C?p nh?t thêm d? li?u cho b?ng GIAOVIEN
	update GIAOVIEN
	set MABM = 'MMT'
	where (MAGV = '001')
	update GIAOVIEN
	set MABM = 'HTTT'
	where (MAGV = '002')
	update GIAOVIEN
	set MABM = 'HTTT'
	where (MAGV = '003')
	update GIAOVIEN
	set MABM = 'VS'
	where (MAGV = '004')
	update GIAOVIEN
	set MABM = N'VL?T'
	where (MAGV = '005')
	update GIAOVIEN
	set MABM = 'VS'
	where (MAGV = '006')
	update GIAOVIEN
	set MABM = 'HPT'
	where (MAGV = '007')
	update GIAOVIEN
	set MABM = 'HPT'
	where (MAGV = '008')
	update GIAOVIEN
	set MABM = 'MMT'
	where (MAGV = '009')
	update GIAOVIEN
	set MABM = 'HPT'
	where (MAGV = '010')
	GO	
	--Hi?n th? các GV ch? nhi?m ?? tài & ch?a ch? nhi?m ?? tài
	SELECT GV.MAGV, GV.HOTEN, DT.MADT,DT.TENDT
FROM dbo.GIAOVIEN AS GV
FULL OUTER JOIN dbo.DETAI AS DT ON DT.GVCNDT = GV.MAGV

-- Xu?t thông tin b? môn ?ã có giáo viên d?y và ch?a có giáo viên d?y.
select bm.MABM, bm.TENBM, gv.HOTEN, gv.GVQLCM  from BOMON bm
full outer join GIAOVIEN gv 
on bm.MABM = gv.MABM

	-- Hi?n th? t?t c? giáo viên và thông tin ng??i thân (n?u có)

	SELECT gv.MAGV, gv.HOTEN, nt.TEN AS TenNguoiThan, nt.PHAI AS PhaiNguoiThan
FROM GIAOVIEN gv
LEFT JOIN NGUOITHAN nt ON gv.MAGV = nt.MAGV;

-- Xu?t ra danh sách nh?ng giáo viên n? có ng??i thân & ch?a có ng??i thân.
SELECT GV.MAGV,GV.HOTEN, NT.TEN
FROM dbo.GIAOVIEN AS GV
FULL OUTER JOIN dbo.NGUOITHAN AS NT ON NT.MAGV = GV.MAGV
WHERE GV.PHAI = N'N?'
--full outer join la cau lenh truy van voi ket qua tra ve tat ca du lieu cua 2 hay nhieu bang  (phep hop)
-- dieu kien la phai co khoa ngoai lien ket giua cac bang muon truy van
--- kieu joinn thi se cac loai truy vann nhu: inner join, full outer join, left join, right joinn, cross join
SELECT gv.MAGV, gv.HOTEN, cd.MACD, cd.TENCD
FROM GIAOVIEN gv
CROSS JOIN CHUDE cd;
select * from GIAOVIEN
--
--L?p danh sách phân công ?ánh giá chéo gi?a các Khoa và ?? tài
--T?o ma tr?n ghép t?ng Khoa v?i t?t c? các ?? tài hi?n có ?? ph?c v? x?p l?ch h?i ??ng ?ánh giá ??c l?p.
SELECT k.MAKHOA, k.TENKHOA, dt.MADT, dt.TENDT
FROM KHOA k
CROSS JOIN DETAI dt;

--Tìm các c?p (Giáo viên - ?? tài) mà giáo viên CH?A T?NG tham gia
SELECT gv.MAGV, gv.HOTEN, dt.MADT, dt.TENDT
FROM GIAOVIEN gv
CROSS JOIN DETAI dt
LEFT JOIN THAMGIADT tg ON gv.MAGV = tg.MAGV AND dt.MADT = tg.MADT
WHERE tg.MAGV IS NULL;

--union: s? g?p d? li?u chung c?a các b?ng l?i v?i nhau:
-- ?i?u ki?n: các c?t g?p ph?i cùng ki?u d? li?u
--------------s? l??ng c?t gi?a các selct ph?i b?ng nhau
SELECT GV.MAGV, GV.HOTEN, DT.MADT,DT.TENDT
FROM dbo.DETAI AS DT
right JOIN dbo.GIAOVIEN AS GV ON DT.GVCNDT = GV.MAGV
--union
SELECT DIENTHOAI AS SoDienThoai, N'S?T Giáo viên' AS Nguon
FROM GV_DT

UNION

SELECT DIENTHOAI AS SoDienThoai, N'S?T V?n phòng Khoa' AS Nguon
FROM KHOA
WHERE DIENTHOAI IS NOT NULL;
--

--select into: s? l?y d? lieiuej truy v?n ? b?ng c? ?? ??a vào b?ng m?i
-- ct: SELECT cot1, cot2, ...
--INTO TenBangMoi
--FROM TenBangCu
--WHERE dieu_kien;

--INSERT INTO ... SELECT dùng ?? sao chép d? li?u t? k?t qu? c?a m?t truy v?n/n
--SELECT và chèn tr?c ti?p vào m?t b?ng ?ã t?n t?i s?n trong c? s? d? li?u.

SELECT MAGV, HOTEN, MABM
FROM GIAOVIEN
WHERE MABM IN (
    SELECT MABM 
    FROM BOMON 
    WHERE TRUONGBM = '001'
);
-- ki?u d? li?u t? ??nh ngh?a
-- EXEC sp_addtype 'tên ki?u d? li?u', 'ki?u d? li?u th?c t?', 'notnull'(có hay không ??u ???c)
--xóa ki?u d? li?u: EXEC sp_droptype 'tên ki?u d? li?u'

select * from GIAOVIEN
--declare: t?o m?t bi?n d? li?u l?u l?i và tái s? d?ng l?i
-- declare @t int
--ví d?: l?y ra l??ng giao viên có m?c l??ng nh? nh?t
--declare @MinLuongMaGV char(10)
--select @MinLuongMaGV = MAGV from GIAOVIEN where LUONG = (select Min(Luong) from GIAOVIEN) 
--select gv.MAGV, gv.HOTEN, gv.LUONG from GIAOVIEN gv 
--where gv.MAGV = @MinLuongMaGV

CREATE PROC sp_ThongKeGiaoVienTheoBM
    @MaBM nchar(4),              -- Input parameter
    @TongSoGV INT OUTPUT,        -- Output parameter 1
    @LuongTrungBinh FLOAT OUTPUT -- Output parameter 2
AS
BEGIN
    SELECT 
        @TongSoGV = COUNT(MAGV),
        @LuongTrungBinh = AVG(LUONG)
    FROM GIAOVIEN
    WHERE MABM = @MaBM;
END
GO

-- Cách g?i và l?y giá tr? Output:
DECLARE @Count INT, @AvgSalary FLOAT;
EXEC sp_ThongKeGiaoVienTheoBM 
    @MaBM = 'HTTT', 
    @TongSoGV = @Count OUTPUT, 
    @LuongTrungBinh = @AvgSalary OUTPUT;

SELECT @Count AS SoLiemGV, @AvgSalary AS LuongTB;

