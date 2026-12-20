USE Nhom1_QLXuatKho;  
GO

create or alter procedure usp_LoaiHang_SelectAll
AS
BEGIN
    SELECT MaLH, TenLH, Mota FROM LoaiHang ORDER BY MaLH;
END;
GO

create or alter procedure usp_HangHoa_SelectAll
AS
BEGIN
    SELECT MaHH,MaLH,MaVach,TenHH,DonViTinh,DonGiaVon,SoLuongTon,DinhMucToiThieu FROM HangHoa ORDER BY TenHH;
END;
GO

create or alter procedure usp_PhieuXuat_Duyet
    @MaPX INT, @NguoiDuyet VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRY
        BEGIN TRAN;
        IF NOT EXISTS (SELECT 1 FROM PhieuXuat WITH (UPDLOCK,HOLDLOCK) WHERE MaPX=@MaPX AND TrangThai=N'Cho Duyet')
            THROW 50001, N'Phieu khong o trang thai Cho Duyet.', 1;
        IF NOT EXISTS (SELECT 1 FROM CTPhieuXuat WHERE MaPX=@MaPX)
            THROW 50002, N'Phieu chua co chi tiet.', 1;
        IF EXISTS (SELECT 1 FROM CTPhieuXuat c JOIN HangHoa h WITH (UPDLOCK,HOLDLOCK) ON h.MaHH=c.MaHH WHERE c.MaPX=@MaPX AND h.SoLuongTon<c.SoLuongXuat)
            THROW 50003, N'Ton kho khong du.', 1;
        UPDATE h SET SoLuongTon=h.SoLuongTon-c.SoLuongXuat FROM HangHoa h JOIN CTPhieuXuat c ON c.MaHH=h.MaHH WHERE c.MaPX=@MaPX;
        UPDATE PhieuXuat SET TrangThai=N'Da Duyet',NguoiDuyet=@NguoiDuyet,NgayDuyet=GETDATE() WHERE MaPX=@MaPX;
        COMMIT;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT>0 ROLLBACK;
        THROW;
    END CATCH;
END;
GO

create or alter procedure usp_ThongKe_HangHoaXuat
AS
BEGIN
    SELECT h.MaHH,h.TenHH,SUM(c.SoLuongXuat) AS TongSoLuongXuat
    FROM CTPhieuXuat c JOIN PhieuXuat p ON p.MaPX=c.MaPX JOIN HangHoa h ON h.MaHH=c.MaHH
    WHERE p.TrangThai=N'Da Duyet' GROUP BY h.MaHH,h.TenHH ORDER BY TongSoLuongXuat DESC;
END;
GO

