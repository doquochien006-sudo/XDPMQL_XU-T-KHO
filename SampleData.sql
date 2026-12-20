USE Nhom1_QLXuatKho;
GO


-- 1. THEM DU LIEU TAI KHOAN

INSERT INTO TaiKhoan
(MaTK, TenDN, MatKhau, HoTen, VaiTro, TrangThai)
VALUES
('TK01', 'ql_kho1', '123456', N'Do Quoc Hien', N'Quan Ly Kho', 1),
('TK02', 'nv_kho2', '123456', N'Pham Trung Duc', N'Nhan Vien Kho', 1),
('TK03', 'ql_kho3', '123456', N'Nguyen Minh Hieu', N'Quan Ly Kho', 1),
('TK04', 'nv_kho4', '123456', N'Nguyen Huu Hoang', N'Nhan Vien Kho', 1);


-- 2. THEM DU LIEU LOAI HANG

INSERT INTO LoaiHang
(MaLH, TenLH, Mota)
VALUES
('LH01', N'Do uong',N'Nuoc suoi, nuoc ngot, tra dong chai'),
('LH02', N'Banh keo',N'Banh quy, banh mi, keo dong goi'),
('LH03', N'Gia vi - Nhu yeu pham',N'Dau an, duong, gao, gia vi nau an'),
('LH04', N'Do gia dung',N'Dao, keo, noi, chao');


-- 3. THEM DU LIEU NOI NHAN XUAT

INSERT INTO NoiNhanXuat
(MaNN, TenNN, NhomNoiNhan, Mota)
VALUES
('NN01', N'Quay trung bay chinh',N'Quay Trung Bay',N'Ke hang khu vuc ban le'),
('NN02', N'Bo phan hanh chinh',N'Bo Phan Noi Bo',N'Xuat dung noi bo cua hang'),
('NN03', N'Khu hang doi tra loi',N'Khu Vuc Hang Loi',N'Hang hu hong, bao bi rach cho xu ly');

-- 4. THEM DU LIEU HANG HOA

INSERT INTO HangHoa
(MaHH, MaLH, MaVach, TenHH, DonViTinh,DonGiaVon, SoLuongTon, DinhMucToiThieu)
VALUES
('HH01', 'LH01', '8938501001', N'Nuoc suoi tinh khiet 500ml', N'Chai', 4000, 150, 30),
('HH02', 'LH01', '8938501002', N'Tra xanh dong chai 450ml', N'Chai', 7500, 100, 20),
('HH03', 'LH02', '8938501003', N'Banh quy bo hop 300g', N'Hop', 24000, 80, 15),
('HH04', 'LH03', '8938501004', N'Dau an thuc vat 1L', N'Chai', 32000, 60, 10),
('HH05', 'LH01', '8938501005', N'Nuoc khoang Lavie 500ml', N'Chai', 4000, 150, 30),
('HH06', 'LH01', '8938501006', N'Coca Cola 330ml', N'Lon', 8000, 120, 25),
('HH07', 'LH01', '8938501007', N'Pepsi 330ml', N'Lon', 7800, 100, 20),
('HH08', 'LH02', '8938501008', N'Banh Oreo socola 133g', N'Goi', 12000, 75, 15),
('HH09', 'LH02', '8938501009', N'Banh Chocopie 360g', N'Hop', 38000, 50, 10),
('HH10', 'LH02', '8938501010', N'Keo deo trai cay 100g', N'Goi', 10000, 60, 10),
('HH11', 'LH02', '8938501011', N'Banh quy Cosy 200g', N'Goi', 18000, 65, 15),
('HH12', 'LH03', '8938501012', N'Duong kinh trang 1kg', N'Kg', 22000, 50, 10),
('HH13', 'LH03', '8938501013', N'Muoi i-ot 500g', N'Goi', 5000, 100, 20),
('HH14', 'LH03', '8938501014', N'Nuoc mam Nam Ngu 500ml', N'Chai', 18000, 70, 15),
('HH15', 'LH03', '8938501015', N'Bot ngot 454g', N'Goi', 25000, 45, 10),
('HH16', 'LH04', '8938501016', N'Noi inox 20cm', N'Cai', 120000, 25, 5),
('HH17', 'LH04', '8938501017', N'Chao chong dinh 24cm', N'Cai', 95000, 30, 5),
('HH18', 'LH04', '8938501018', N'Bo dao nha bep', N'Bo', 65000, 20, 5),
('HH19', 'LH04', '8938501019', N'Keo nha bep', N'Cai', 25000, 35, 5),
('HH20', 'LH04', '8938501020', N'Am dun nuoc inox', N'Cai', 150000, 15, 5);


-- 5. THEM DU LIEU PHIEU XUAT

DECLARE @MaPX1 INT;--Khai bao bien de luu ma cua phieu xuat 
DECLARE @MaPX2 INT;
DECLARE @MaPX3 INT;

-- Phieu xuat 1: Da duyet
INSERT INTO PhieuXuat
(NgayLap, MaNN, NguoiLap, NguoiDuyet,
 NgayDuyet, TrangThai, LyDoTuCHoi, GhiChu)
VALUES
(GETDATE(), 'NN01', 'TK01', 'TK03',
 GETDATE(), N'Da Duyet', NULL,
 N'Xuat bo sung hang len quay trung bay');

SET @MaPX1 = SCOPE_IDENTITY();--SCOPE_IDENTITY() lấy mã IDENTITY vừa được tạo bởi câu INSERT


-- Phieu xuat 2: Cho duyet
INSERT INTO PhieuXuat
(NgayLap, MaNN, NguoiLap, NguoiDuyet,
 NgayDuyet, TrangThai, LyDoTuCHoi, GhiChu)
VALUES
(GETDATE(), 'NN02', 'TK02', 'TK03',
 NULL, N'Cho Duyet', NULL,
 N'Xuat do uong cho bo phan noi bo');

SET @MaPX2 = SCOPE_IDENTITY();


-- Phieu xuat 3: Da huy
INSERT INTO PhieuXuat
(NgayLap, MaNN, NguoiLap, NguoiDuyet,
 NgayDuyet, TrangThai, LyDoTuCHoi, GhiChu)
VALUES
(GETDATE(), 'NN03', 'TK01', 'TK03',
 GETDATE(), N'Da Huy',
 N'Chua co bien ban kiem ke hang loi',
 N'Phieu xuat hang loi tam huy');

SET @MaPX3 = SCOPE_IDENTITY();

-- 6. THEM DU LIEU CHI TIET PHIEU XUAT

INSERT INTO CTPhieuXuat
(MaPX, MaHH, SoLuongXuat, DonGiaXuat, GhiChu)
VALUES
(1, 'HH01', 20, 5500, N'Lo moi nhap'),
(2, 'HH02', 12, 9000, N'Dung cho su kien noi bo'),
(3, 'HH04', 2, 32000, N'Hang mop nhe');


-- KIEM TRA DU LIEU CAC BANG
SELECT * FROM TaiKhoan;

SELECT * FROM LoaiHang;

SELECT * FROM NoiNhanXuat;

SELECT * FROM HangHoa
ORDER BY MaHH;

SELECT * FROM PhieuXuat;

SELECT * FROM CTPhieuXuat;

GO
