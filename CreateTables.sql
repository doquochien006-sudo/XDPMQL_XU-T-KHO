CREATE DATABASE Nhom1_QLXuatKho;
GO
USE Nhom1_QLXuatKho;
GO
Create table TaiKhoan(
MaTK Varchar(20)
	Constraint PK_TaiKhoan Primary Key,
TenDN Varchar(20)
	Constraint UQ_TaiKhoan Unique,
MatKhau Varchar(255) NOT NULL,
HoTen nVarchar(100) NOT NULL,
VaiTro nvarchar(20) NOT Null
    Constraint CK_TaiKhoan_VaiTro
	Check (VaiTro IN (N'Nhan Vien Kho',N'Quan Ly Kho')),
TrangThai BIT Not Null
   CONSTRAINT DF_TaiKhoan_TrangThai DEFAULT 1
);

Create table LoaiHang(
MaLH Varchar(20) Not Null
    Constraint PK_LoaiHang Primary Key,
TenLH Nvarchar(100) Not Null
    Constraint UQ_LoaiHang Unique,
Mota Nvarchar(255) Not Null
);

Create table HangHoa(
MaHH Varchar(20) NOT NULL
    Constraint PK_HangHoa Primary Key,
MaLH Varchar(20) NOT NULL
    Constraint FK_HangHoa_LoaiHang References LoaiHang(MaLH),
MaVach Varchar(20) Not null
    Constraint UQ_HangHoa Unique,
TenHH Nvarchar(150) Not Null,
DonViTinh Nvarchar(20) Not Null,
DonGiaVon Decimal(18,2) Not Null
    Constraint DF_HangHoa_DonGiaVon DEFAULT 0,
	Constraint CK_HangHoa_DonGiaVon 
	Check (DonGiaVon >= 0),
SoLuongTon int Not Null
   CONSTRAINT DF_HangHoa_SoLuongTon DEFAULT 0,
   CONSTRAINT CK_HangHoa_SoLuongTon
   check (SoLuongTon >= 0),
DinhMucToiThieu int Not Null
   CONSTRAINT DF_HangHoa_DinhMucToiThieu DEFAULT 0,
   CONSTRAINT CK_HangHoa_DinhMucToiThieu
   check (DinhMucToiThieu >= 0), 
   );

  Create table NoiNhanXuat (
  MaNN Varchar(20) Not Null
      Constraint PK_NoiNhanXuat Primary Key,
TenNN Nvarchar(100) Not Null
      Constraint UQ_NoiNhanXuat Unique,
NhomNoiNhan Nvarchar(30) Not Null
      Constraint CK_NoiNhanXuat_NhomNoiNhan
	  Check (NhomNoiNhan IN (N'Quay Trung Bay',N'Bo Phan Noi Bo',N'Khu Vuc Hang Loi')),
Mota Nvarchar(255) NUll
);

Create Table PhieuXuat (
MaPX int identity(1,1) Not Null
     Constraint PK_PhieuXuat Primary Key,
NgayLap DATETIME Not NUll
     Constraint DF_PhieuXuat DEFAULT 
	 GetDate(),
MaNN Varchar(20) Not NUll
     Constraint FK_PhieXuat_NoiNhanXuat References NoiNhanXuat(MaNN),
NguoiLap Varchar(20) NOt NUll
     Constraint FK_PhieXuat_NguoiLap References TaiKhoan(MaTK),
NguoiDuyet Varchar(20) Not Null
     Constraint FK_PhieXuat_NguoiDuyet References TaiKhoan(MaTK),
NgayDuyet DATETIME NUll,
TrangThai Nvarchar(20) not null
     Constraint DF_PhieuXuat_TrangThai Default N'Cho Duyet'
	 Check (TrangThai IN (N'Cho Duyet',N'Da Duyet',N'Da Huy',N'Da Huy')),
LyDoTuCHoi Nvarchar(255) Null,
GhiChu Nvarchar(255) Null
);
Create table CTPhieuXuat (
    MaPX INT NOT NULL
        CONSTRAINT FK_CTPhieuXuat_MaPX FOREIGN KEY (MaPX) REFERENCES PhieuXuat(MaPX),
   MaHH VARCHAR(20) NOT NULL
        CONSTRAINT FK_CTPhieuXuat_MaHH FOREIGN KEY (MaHH) REFERENCES HangHoa(MaHH),
    CONSTRAINT PK_CTPhieuXuat PRIMARY KEY (MaPX, MaHH),
SoLuongXuat int NOT NULL
	Constraint CK_CTPhieuXuat_SoLuongXuat
	Check(SoLuongXuat >= 0),
DonGiaXuat decimal(18,2) not null
	constraint CK_CTPhieuXuat_DonGiaXuat
	Check(DonGiaXuat >=0),
GhiChu Nvarchar(200) null
);