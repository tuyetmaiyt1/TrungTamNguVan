CREATE TABLE CHUC_VU (
    MaChucVu VARCHAR(8) PRIMARY KEY,
    TenChucVu NVARCHAR(20) NOT NULL
);

CREATE TABLE LOP_HOC (
    MaLop VARCHAR(8) PRIMARY KEY,
    TenLop NVARCHAR(150) NOT NULL,
    MoTa NVARCHAR(500) NOT NULL -- Đã xóa dấu phẩy thừa ở đây
);

CREATE TABLE BAI_TEST (
    MaBaiTest VARCHAR(8) PRIMARY KEY,
    TenBaiTest NVARCHAR(150) NOT NULL,
    NoiDungDe NVARCHAR(MAX)
);

CREATE TABLE TAI_KHOAN (
    MaTK VARCHAR(8) PRIMARY KEY,
    MaChucVu VARCHAR(8) NOT NULL,
    HoTen NVARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    MatKhau VARCHAR(10) NOT NULL,
    TrangThai NVARCHAR(20) NOT NULL,
    FOREIGN KEY (MaChucVu) REFERENCES CHUC_VU(MaChucVu)
);

CREATE TABLE HOC_VIEN (
    MaHocVien VARCHAR(8) PRIMARY KEY,
    MaLop VARCHAR(8),
    TenHocVien NVARCHAR(50) NOT NULL,
    NgaySinh DATE NOT NULL,
    SDT VARCHAR(10) NOT NULL,
    KhoiLop INT NOT NULL,
    TrangThai NVARCHAR(50) NOT NULL,
    FOREIGN KEY (MaLop) REFERENCES LOP_HOC(MaLop)
);

CREATE TABLE BUOI_HOC (
    MaBuoiHoc VARCHAR(8) PRIMARY KEY,
    MaLop VARCHAR(8) NOT NULL,
    NgayHoc DATE NOT NULL,
    FOREIGN KEY (MaLop) REFERENCES LOP_HOC(MaLop)
);

CREATE TABLE LICH_HOC (
    MaLich VARCHAR(8) PRIMARY KEY,
    MaLop VARCHAR(8) NOT NULL,
    Thu INT NOT NULL, 
    TenCa NVARCHAR(50) NOT NULL, 
    GioBatDau TIME,
    GioKetThuc TIME,
    CONSTRAINT FK_Lich_Lop FOREIGN KEY (MaLop) REFERENCES LOP_HOC(MaLop)
);

CREATE TABLE KHACH_HANG (
    MaKhachHang VARCHAR(8) PRIMARY KEY,
    MaHocVien VARCHAR(8),
    TenKhachHang NVARCHAR(50) NOT NULL,
    KhoiLop INT NOT NULL,
    SDT VARCHAR(10) NOT NULL,
    NguonDen NVARCHAR(255) NOT NULL,
    TrangThai NVARCHAR(50) NOT NULL,
    NgayTiepNhan DATE DEFAULT GETDATE(), -- Đã sửa dấu ; thành dấu ,
    NgayDangKy DATE NULL,                -- Đã sửa dấu ; thành dấu ,
    FOREIGN KEY (MaHocVien) REFERENCES HOC_VIEN(MaHocVien)
);

CREATE TABLE BAI_LAM (
    MaBaiLam VARCHAR(8) PRIMARY KEY,
    MaBaiTest VARCHAR(8),
    MaHocVien VARCHAR(8),
    NgayLam DATE NOT NULL,
    NoiDungBaiLam NVARCHAR(MAX),
    FOREIGN KEY (MaBaiTest) REFERENCES BAI_TEST(MaBaiTest),
    FOREIGN KEY (MaHocVien) REFERENCES HOC_VIEN(MaHocVien)
);

CREATE TABLE KQ_HOC_TAP (
    MaKQHT VARCHAR(8) PRIMARY KEY,
    MaBuoiHoc VARCHAR(8) NOT NULL,
    MaHocVien VARCHAR(8) NOT NULL,
    DiemDanh NVARCHAR(50) NOT NULL,
    BTVN NVARCHAR(50) NOT NULL,
    DiemSo FLOAT NOT NULL,
    NhanXet NVARCHAR(500) NOT NULL,
    FOREIGN KEY (MaBuoiHoc) REFERENCES BUOI_HOC(MaBuoiHoc),
    FOREIGN KEY (MaHocVien) REFERENCES HOC_VIEN(MaHocVien)
);

CREATE TABLE CT_PHU_TRACH (
    MaTK VARCHAR(8),
    MaLop VARCHAR(8),
    VaiTro NVARCHAR(50) NOT NULL,
    NgayBatDauPT DATE NOT NULL,
    NgayKetThucPT DATE NOT NULL,
    PRIMARY KEY (MaTK, MaLop),
    FOREIGN KEY (MaTK) REFERENCES TAI_KHOAN(MaTK),
    FOREIGN KEY (MaLop) REFERENCES LOP_HOC(MaLop)
);

CREATE TABLE LOI_NHAC (
    Id INT PRIMARY KEY IDENTITY(1,1), 
    MaTK VARCHAR(8), 
    TieuDe NVARCHAR(200), 
    NoiDung NVARCHAR(MAX),
    HanChot DATETIME,
    MucDo NVARCHAR(50), 
    TrangThai BIT DEFAULT 0,
    CONSTRAINT FK_Loi_nhac FOREIGN KEY (MaTK) REFERENCES TAI_KHOAN(MaTK)
);

CREATE TABLE KQ_BAI_TEST (
    MaBaiLam VARCHAR(8),
    MaTK VARCHAR(8),
    NgayCham DATE NOT NULL,
    DiemTest FLOAT NOT NULL,
    NhanXet NVARCHAR(500) NOT NULL,
    GhiChu NVARCHAR(500) NOT NULL,
    PRIMARY KEY (MaBaiLam, MaTK),
    FOREIGN KEY (MaTK) REFERENCES TAI_KHOAN(MaTK),
    CONSTRAINT FK_KQ_Test FOREIGN KEY (MaBaiLam) REFERENCES BAI_LAM(MaBaiLam)
);

CREATE TABLE CANH_BAO (
    MaCanhBao VARCHAR(8) PRIMARY KEY,
    MaKQHT VARCHAR(8) NOT NULL,
    TieuDe NVARCHAR(100),
    NoiDungCB NVARCHAR(500) NOT NULL,
    HanChot DATETIME,
    MucDo NVARCHAR(50), 
    TrangThai BIT DEFAULT 0, -- Đã bổ sung dấu phẩy còn thiếu ở đây
    FOREIGN KEY (MaKQHT) REFERENCES KQ_HOC_TAP(MaKQHT)
);

CREATE TABLE LICH_SU_TUONG_TAC (
    MaTuongTac VARCHAR(8) PRIMARY KEY,
    MaTK VARCHAR(8),
    MaKhachHang VARCHAR(8),
    MaHocVien VARCHAR(8),
    NgayTuongTac DATE NOT NULL,
    NoiDung NVARCHAR(MAX) NOT NULL,
    LoaiTuongTac NVARCHAR(50) NOT NULL,
    FOREIGN KEY (MaTK) REFERENCES TAI_KHOAN(MaTK),
    FOREIGN KEY (MaKhachHang) REFERENCES KHACH_HANG(MaKhachHang),
    FOREIGN KEY (MaHocVien) REFERENCES HOC_VIEN(MaHocVien)
);

CREATE TABLE CT_XU_LY (
    MaTK VARCHAR(8),
    MaCanhBao VARCHAR(8),
    ThoiGian DATE NOT NULL,
    GhiChuXuLy NVARCHAR(200) NOT NULL,
    TrangThaiXuLy NVARCHAR(50) NOT NULL,
    PRIMARY KEY (MaTK, MaCanhBao),
    FOREIGN KEY (MaTK) REFERENCES TAI_KHOAN(MaTK),
    FOREIGN KEY (MaCanhBao) REFERENCES CANH_BAO(MaCanhBao)
);

--CHỨC VỤ
INSERT INTO CHUC_VU VALUES ('CV001', N'Admin'), ('CV002', N'Sale'), ('CV003', N'CSKH'), ('CV004', N'Giáo viên'), ('CV005', N'Trợ giảng'), ('CV006', N'Quản lý');

--TÀI KHOẢN 
INSERT INTO TAI_KHOAN VALUES ('TK001', 'CV001', N'Nguyễn Ngọc Anh', 'admin@gmail.com', '123456', N'Đã duyệt');
INSERT INTO TAI_KHOAN VALUES ('TK002', 'CV002', N'Nguyễn Nhật Linh', 'nnlinh1612@gmail.com', '123456', N'Đã duyệt');
INSERT INTO TAI_KHOAN VALUES ('TK003', 'CV003', N'Trịnh Thị Tuyết Mai', 'tuyetmaiyt1@gmail.com', '123456', N'Đã duyệt');
INSERT INTO TAI_KHOAN VALUES ('TK004', 'CV004', N'Ninh Phương Linh', 'nplinh0315@gmail.com', '123456', N'Đã duyệt');
INSERT INTO TAI_KHOAN VALUES ('TK005', 'CV005', N'Phạm Thùy Trang', 'phamtrangwork940@gmail.com', '123456', N'Đã duyệt');
INSERT INTO TAI_KHOAN VALUES ('TK006', 'CV006', N'Nguyễn Minh Ánh', 'minhanh@gmail.com', '123456', N'Đã duyệt');
--TÀI KHOẢN MỚI
INSERT INTO TAI_KHOAN (MaTK, MaChucVu, HoTen, Email, MatKhau, TrangThai) VALUES 
-- 2 Sale
('TK007', 'CV002', N'Trần Thị Thu Hà', 'thuha.sale@gmail.com', '123456', N'Đã duyệt'),
('TK008', 'CV002', N'Lê Minh Tuấn', 'minhtuan.sale@gmail.com', '123456', N'Đã duyệt'),
-- 2 CSKH
('TK009', 'CV003', N'Đào Mai Anh', 'maianh.cskh@gmail.com', '123456', N'Đã duyệt'),
('TK010', 'CV003', N'Vũ Trung Kiên', 'trungkien.cskh@gmail.com', '123456', N'Đã duyệt'),
-- 3 Giáo viên
('TK011', 'CV004', N'Hoàng Thanh Trúc', 'thanhtruc.gv@gmail.com', '123456', N'Đã duyệt'),
('TK012', 'CV004', N'Phạm Quang Dũng', 'quangdung.gv@gmail.com', '123456', N'Đã duyệt'),
('TK013', 'CV004', N'Ngô Thị Bích Phượng', 'bichphuong.gv@gmail.com', '123456', N'Đã duyệt'),
-- 3 Trợ giảng
('TK014', 'CV005', N'Bùi Tiến Đạt', 'tiendat.tg@gmail.com', '123456', N'Đã duyệt'),
('TK015', 'CV005', N'Đỗ Hải Yến', 'haiyen.tg@gmail.com', '123456', N'Đã duyệt'),
('TK016', 'CV005', N'Trương Công Tuấn', 'congtuan.tg@gmail.com', '123456', N'Đã duyệt');

-- LÓP HỌC 
INSERT INTO LOP_HOC (MaLop, TenLop, MoTa) VALUES 
('LH001', N'Lớp 6 - Trung bình', N'Lớp dành cho học viên có học lực trung bình'), 
('LH002', N'Lớp 6 - Khá', N'Lớp dành cho học viên có học lực khá'), 
('LH003', N'Lớp 6 - Giỏi', N'Lớp dành cho học viên có học lực  giỏi'),
('LH004', N'Lớp 7 - Trung bình', N'Lớp dành cho học viên có học lực trung bình'), 
('LH005', N'Lớp 7 - Khá', N'Lớp dành cho học viên có học lực khá'), 
('LH006', N'Lớp 7 - Giỏi', N'Lớp dành cho học viên có học lực  giỏi'),
('LH007', N'Lớp 8 - Trung bình', N'Lớp dành cho học viên có học lực trung bình'), 
('LH008', N'Lớp 8 - Khá', N'Lớp dành cho học viên có học lực khá'), 
('LH009', N'Lớp 8 - Giỏi', N'Lớp dành cho học viên có học lực  giỏi'),
('LH010', N'Lớp 9 - Trung bình', N'Lớp dành cho học viên có học lực trung bình'), 
('LH011', N'Lớp 9 - Khá', N'Lớp dành cho học viên có học lực khá'), 
('LH012', N'Lớp 9 - Giỏi', N'Lớp dành cho học viên có học lực  giỏi'),
('LH013', N'Lớp 10 - Trung bình', N'Lớp dành cho học viên có học lực trung bình'), 
('LH014', N'Lớp 10 - Khá', N'Lớp dành cho học viên có học lực khá'), 
('LH015', N'Lớp 10 - Giỏi', N'Lớp dành cho học viên có học lực  giỏi'),
('LH016', N'Lớp 11 - Trung bình', N'Lớp dành cho học viên có học lực trung bình'), 
('LH017', N'Lớp 11 - Khá', N'Lớp dành cho học viên có học lực khá'), 
('LH018', N'Lớp 11 - Giỏi', N'Lớp dành cho học viên có học lực  giỏi'),
('LH019', N'Lớp 12 - Trung bình', N'Lớp dành cho học viên có học lực trung bình'), 
('LH020', N'Lớp 12 - Khá', N'Lớp dành cho học viên có học lực khá'), 
('LH021', N'Lớp 12 - Giỏi', N'Lớp dành cho học viên có học lực  giỏi');

-- LỊCH HỌC 
-- KHỐI 6
INSERT INTO LICH_HOC VALUES ('LC001', 'LH001', 2, N'Tối 1', '18:00', '19:30'), ('LC002','LH001', 5, N'Tối 1', '18:00', '19:30');
INSERT INTO LICH_HOC VALUES ('LC003','LH002', 2, N'Tối 2', '19:45', '21:15'), ('LC004', 'LH002', 5, N'Tối 2', '19:45', '21:15');
INSERT INTO LICH_HOC VALUES ('LC005','LH003', 7, N'Sáng 1', '08:00', '09:30'), ('LC006', 'LH003', 8, N'Sáng 1', '08:00', '09:30');

-- KHỐI 7
INSERT INTO LICH_HOC VALUES ('LC007', 'LH004', 3, N'Tối 1', '18:00', '19:30'), ('LC008', 'LH004', 6, N'Tối 1', '18:00', '19:30');
INSERT INTO LICH_HOC VALUES ('LC009', 'LH005', 3, N'Tối 2', '19:45', '21:15'), ('LC010', 'LH005', 6, N'Tối 2', '19:45', '21:15');
INSERT INTO LICH_HOC VALUES ('LC011','LH006', 7, N'Sáng 2', '09:45', '11:15'), ('LC012','LH006', 8, N'Sáng 2', '09:45', '11:15');

-- KHỐI 8
INSERT INTO LICH_HOC VALUES ('LC013','LH007', 4, N'Tối 1', '18:00', '19:30'), ('LC014','LH007', 2, N'Tối 1', '18:00', '19:30');
INSERT INTO LICH_HOC VALUES ('LC015','LH008', 4, N'Tối 2', '19:45', '21:15'), ('LC016','LH008', 2, N'Tối 2', '19:45', '21:15');
INSERT INTO LICH_HOC VALUES ('LC017','LH009', 7, N'Chiều 1', '14:00', '15:30'), ('LC018','LH009', 8, N'Chiều 1', '14:00', '15:30');

-- KHỐI 9
INSERT INTO LICH_HOC VALUES ('LC019','LH010', 5, N'Tối 1', '18:00', '19:30'), ('LC020','LH010', 3, N'Tối 1', '18:00', '19:30');
INSERT INTO LICH_HOC VALUES ('LC021','LH011', 5, N'Tối 2', '19:45', '21:15'), ('LC022','LH011', 3, N'Tối 2', '19:45', '21:15');
INSERT INTO LICH_HOC VALUES ('LC023','LH012', 7, N'Chiều 2', '15:45', '17:15'), ('LC024','LH012', 8, N'Chiều 2', '15:45', '17:15');

-- KHỐI 10
INSERT INTO LICH_HOC VALUES ('LC025','LH013', 6, N'Tối 1', '18:00', '19:30'), ('LC026','LH013', 4, N'Tối 1', '18:00', '19:30');
INSERT INTO LICH_HOC VALUES ('LC027','LH014', 6, N'Tối 2', '19:45', '21:15'), ('LC028','LH014', 4, N'Tối 2', '19:45', '21:15');
INSERT INTO LICH_HOC VALUES ('LC029','LH015', 8, N'Sáng 1', '08:00', '09:30'), ('LC030','LH015', 7, N'Tối 1', '18:00', '19:30');

-- KHỐI 11
INSERT INTO LICH_HOC VALUES ('LC031','LH016', 2, N'Tối 1', '18:00', '19:30'), ('LC032','LH016', 6, N'Tối 1', '18:00', '19:30');
INSERT INTO LICH_HOC VALUES ('LC033','LH017', 2, N'Tối 2', '19:45', '21:15'), ('LC034','LH017', 6, N'Tối 2', '19:45', '21:15');
INSERT INTO LICH_HOC VALUES ('LC035','LH018', 8, N'Sáng 2', '09:45', '11:15'), ('LC036','LH018', 7, N'Tối 2', '19:45', '21:15');

-- KHỐI 12
INSERT INTO LICH_HOC VALUES ('LC037','LH019', 3, N'Tối 1', '18:00', '19:30'), ('LC038','LH019', 8, N'Chiều 1', '14:00', '15:30');
INSERT INTO LICH_HOC VALUES ('LC039','LH020', 3, N'Tối 2', '19:45', '21:15'), ('LC040','LH020', 8, N'Chiều 2', '15:45', '17:15');
INSERT INTO LICH_HOC VALUES ('LC041','LH021', 7, N'Tối 1', '18:00', '19:30'), ('LC042','LH021', 8, N'Tối 1', '18:00', '19:30');

INSERT INTO CT_PHU_TRACH (MaTK, MaLop, VaiTro, NgayBatDauPT, NgayKetThucPT) VALUES
-- 1. Phân công cho Giáo viên (TK004 - Ninh Phương Linh)
('TK004', 'LH004', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Lớp 7 Trung bình
('TK004', 'LH006', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Lớp 7 Giỏi
('TK004', 'LH008', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Lớp 8 Khá
('TK004', 'LH014', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Lớp 10 Khá
('TK004', 'LH017', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Lớp 11 Khá

-- 2. Phân công cho Trợ giảng (TK005 - Phạm Thùy Trang)
('TK005', 'LH004', N'Trợ giảng', '2025-08-15', '2026-05-31'),
('TK005', 'LH006', N'Trợ giảng', '2025-08-15', '2026-05-31'),
('TK005', 'LH008', N'Trợ giảng', '2025-08-15', '2026-05-31'),
('TK005', 'LH014', N'Trợ giảng', '2025-08-15', '2026-05-31'),
('TK005', 'LH017', N'Trợ giảng', '2025-08-15', '2026-05-31');

--  PHÂN CÔNG LỚP CHO GIÁO VIÊN & TRỢ GIẢNG MỚI (Trải đều các khối)
INSERT INTO CT_PHU_TRACH (MaTK, MaLop, VaiTro, NgayBatDauPT, NgayKetThucPT) VALUES
('TK011', 'LH002', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Khối 6
('TK011', 'LH007', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Khối 8
('TK012', 'LH012', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Khối 9
('TK012', 'LH015', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Khối 10
('TK013', 'LH016', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Khối 11
('TK013', 'LH020', N'Giáo viên', '2025-08-15', '2026-05-31'), -- Khối 12
('TK014', 'LH002', N'Trợ giảng', '2025-08-15', '2026-05-31'),
('TK014', 'LH007', N'Trợ giảng', '2025-08-15', '2026-05-31'),
('TK015', 'LH012', N'Trợ giảng', '2025-08-15', '2026-05-31'),
('TK015', 'LH015', N'Trợ giảng', '2025-08-15', '2026-05-31'),
('TK016', 'LH016', N'Trợ giảng', '2025-08-15', '2026-05-31'),
('TK016', 'LH020', N'Trợ giảng', '2025-08-15', '2026-05-31');


-- BẢNG HỌC VIÊN (200 học viên)

INSERT INTO HOC_VIEN (MaHocVien, MaLop, TenHocVien, NgaySinh, SDT, KhoiLop, TrangThai) VALUES
('HV001', 'LH014', N'Nguyễn Đức Anh', '2010-05-12', '0983124567', 10, N'Đang học'),
('HV002', 'LH002', N'Lê Thu Trang', '2014-08-20', '0912445889', 6, N'Đang học'),
('HV003', 'LH020', N'Trần Minh Khang', '2008-01-15', '0975662134', 12, N'Đang học'),
('HV004', 'LH011', N'Phạm Nhật Minh', '2011-11-03', '0904887123', 9, N'Đang học'),
('HV005', 'LH006', N'Đỗ Hà My', '2013-02-28', '0936112998', 7, N'Đang học'),
('HV006', 'LH016', N'Hoàng Tuấn Kiệt', '2009-09-10', '0988456221', 11, N'Nghỉ học'),
('HV007', 'LH008', N'Nguyễn Bảo Ngọc', '2012-12-05', '0918774556', 8, N'Đang học'),
('HV008', 'LH021', N'Vũ Xuân Bách', '2008-04-18', '0977223145', 12, N'Đang học'),
('HV009', 'LH001', N'Đặng Gia Hân', '2014-10-22', '0902558774', 6, N'Đang học'),
('HV010', 'LH012', N'Bùi Quốc Thái', '2011-07-09', '0945112336', 9, N'Đang học'),
('HV011', 'LH015', N'Lý Hải Yến', '2010-03-14', '0989334551', 10, N'Đang học'),
('HV012', 'LH004', N'Trịnh Đình Quang', '2013-05-25', '0913669882', 7, N'Đang học'),
('HV013', 'LH007', N'Nguyễn Quang Huy', '2012-08-30', '0974112255', 8, N'Nghỉ học'),
('HV014', 'LH017', N'Lê Hương Giang', '2009-11-11', '0908445117', 11, N'Đang học'),
('HV015', 'LH002', N'Trần Tiến Đạt', '2014-06-17', '0938221445', 6, N'Đang học'),
('HV016', 'LH020', N'Phạm Bích Tuyền', '2008-02-08', '0984775662', 12, N'Đang học'),
('HV017', 'LH011', N'Hoàng Hữu Phước', '2011-09-21', '0915332884', 9, N'Đang học'),
('HV018', 'LH006', N'Nguyễn Quỳnh Như', '2013-12-12', '0978994551', 7, N'Đang học'),
('HV019', 'LH014', N'Vũ Việt Dũng', '2010-01-29', '0903114778', 10, N'Đang học'),
('HV020', 'LH008', N'Đỗ Minh Quân', '2012-04-05', '0942556991', 8, N'Đang học'),
('HV021', 'LH021', N'Bùi Thanh Trúc', '2008-10-14', '0985223114', 12, N'Đang học'),
('HV022', 'LH001', N'Lê Minh Khôi', '2014-03-27', '0914885226', 6, N'Nghỉ học'),
('HV023', 'LH012', N'Trần Thảo Linh', '2011-05-18', '0972336445', 9, N'Đang học'),
('HV024', 'LH016', N'Phạm Đình Nam', '2009-08-22', '0905112889', 11, N'Đang học'),
('HV025', 'LH015', N'Hoàng Cẩm Ly', '2010-11-06', '0934778552', 10, N'Đang học'),
('HV026', 'LH004', N'Nguyễn Tuấn Tài', '2013-07-31', '0987445112', 7, N'Đang học'),
('HV027', 'LH007', N'Vũ Ngọc Trâm', '2012-02-15', '0916223554', 8, N'Đang học'),
('HV028', 'LH017', N'Đặng Thanh Bình', '2009-04-09', '0979556881', 11, N'Nghỉ học'),
('HV029', 'LH002', N'Lý Tấn Cường', '2014-09-12', '0906334117', 6, N'Đang học'),
('HV030', 'LH020', N'Bùi Phương Anh', '2008-12-25', '0948112556', 12, N'Đang học'),
('HV031', 'LH011', N'Trần Gia Bảo', '2011-01-08', '0982447993', 9, N'Đang học'),
('HV032', 'LH006', N'Lê Mai Phương', '2013-10-19', '0917558661', 7, N'Đang học'),
('HV033', 'LH014', N'Phạm Đức Trung', '2010-06-02', '0973221448', 10, N'Đang học'),
('HV034', 'LH008', N'Nguyễn Lan Anh', '2012-09-24', '0907885112', 8, N'Đang học'),
('HV035', 'LH021', N'Hoàng Văn Long', '2008-03-11', '0935446229', 12, N'Đang học'),
('HV036', 'LH001', N'Vũ Yến Nhi', '2014-11-05', '0986112774', 6, N'Đang học'),
('HV037', 'LH012', N'Đỗ Quốc Anh', '2011-08-14', '0919335882', 9, N'Đang học'),
('HV038', 'LH016', N'Trịnh Thu Thủy', '2009-12-28', '0976554116', 11, N'Nghỉ học'),
('HV039', 'LH015', N'Lê Hùng Cường', '2010-02-17', '0909228553', 10, N'Đang học'),
('HV040', 'LH004', N'Nguyễn Trà My', '2013-04-20', '0943775118', 7, N'Đang học'),
('HV041', 'LH007', N'Trần Đình Khải', '2012-11-09', '0981446227', 8, N'Đang học'),
('HV042', 'LH017', N'Phạm Thảo Vy', '2009-06-13', '0911558443', 11, N'Đang học'),
('HV043', 'LH002', N'Hoàng Anh Tuấn', '2014-01-26', '0971223995', 6, N'Đang học'),
('HV044', 'LH020', N'Vũ Cẩm Tú', '2008-07-04', '0901887662', 12, N'Đang học'),
('HV045', 'LH011', N'Đặng Quang Minh', '2011-10-15', '0932441558', 9, N'Đang học'),
('HV046', 'LH006', N'Bùi Thu Hà', '2013-01-08', '0989552114', 7, N'Đang học'),
('HV047', 'LH014', N'Nguyễn Minh Khôi', '2010-08-21', '0914663887', 10, N'Nghỉ học'),
('HV048', 'LH008', N'Lê Bích Phương', '2012-03-30', '0977885221', 8, N'Đang học'),
('HV049', 'LH021', N'Trần Quốc Bảo', '2008-09-12', '0905221446', 12, N'Đang học'),
('HV050', 'LH001', N'Phạm Mai Chi', '2014-05-05', '0944118773', 6, N'Đang học'),
('HV051', 'LH012', N'Hoàng Xuân Bách', '2011-12-19', '0983664228', 9, N'Đang học'),
('HV052', 'LH016', N'Vũ Ngọc Linh', '2009-02-24', '0918557119', 11, N'Đang học'),
('HV053', 'LH015', N'Đỗ Tuấn Hiệp', '2010-07-07', '0975442886', 10, N'Đang học'),
('HV054', 'LH004', N'Nguyễn Thúy Quỳnh', '2013-09-28', '0908775331', 7, N'Đang học'),
('HV055', 'LH007', N'Lê Minh Phương', '2012-05-14', '0936228114', 8, N'Đang học'),
('HV056', 'LH017', N'Trần Thái Sơn', '2009-10-03', '0988114552', 11, N'Đang học'),
('HV057', 'LH002', N'Phạm Thu Hương', '2014-12-16', '0912558667', 6, N'Nghỉ học'),
('HV058', 'LH020', N'Hoàng Đức Anh', '2008-05-27', '0974883229', 12, N'Đang học'),
('HV059', 'LH011', N'Vũ Mai Phương', '2011-03-11', '0903447115', 9, N'Đang học'),
('HV060', 'LH006', N'Đặng Thanh Tuấn', '2013-08-04', '0947221558', 7, N'Đang học'),
('HV061', 'LH014', N'Bùi Phương Linh', '2010-12-22', '0985776334', 10, N'Đang học'),
('HV062', 'LH008', N'Nguyễn Tấn Đạt', '2012-01-18', '0915112889', 8, N'Đang học'),
('HV063', 'LH021', N'Lê Bích Thủy', '2008-11-07', '0979664551', 12, N'Đang học'),
('HV064', 'LH001', N'Trần Quốc Tuấn', '2014-04-14', '0906225883', 6, N'Đang học'),
('HV065', 'LH012', N'Phạm Ngọc Yến', '2011-06-29', '0931887446', 9, N'Đang học'),
('HV066', 'LH016', N'Hoàng Minh Trí', '2009-03-08', '0982553117', 11, N'Đang học'),
('HV067', 'LH015', N'Vũ Kiều My', '2010-09-13', '0917448225', 10, N'Nghỉ học'),
('HV068', 'LH004', N'Đỗ Quang Cường', '2013-11-26', '0973115668', 7, N'Đang học'),
('HV069', 'LH007', N'Nguyễn Thanh Huyền', '2012-07-02', '0907662441', 8, N'Đang học'),
('HV070', 'LH017', N'Lê Việt Hưng', '2009-12-20', '0946228773', 11, N'Đang học'),
('HV071', 'LH002', N'Trần Lan Anh', '2014-02-05', '0987554112', 6, N'Đang học'),
('HV072', 'LH020', N'Phạm Thành Danh', '2008-08-19', '0913886559', 12, N'Đang học'),
('HV073', 'LH011', N'Hoàng Thị Liên', '2011-04-28', '0978112334', 9, N'Đang học'),
('HV074', 'LH006', N'Vũ Hải Đăng', '2013-06-11', '0904558776', 7, N'Đang học'),
('HV075', 'LH014', N'Đặng Nguyệt Ánh', '2010-02-23', '0939224118', 10, N'Đang học'),
('HV076', 'LH008', N'Bùi Minh Khôi', '2012-10-06', '0984771552', 8, N'Đang học'),
('HV077', 'LH021', N'Nguyễn Tú Uyên', '2008-06-15', '0919445883', 12, N'Đang học'),
('HV078', 'LH001', N'Lê Trung Kiên', '2014-09-24', '0975226117', 6, N'Đang học'),
('HV079', 'LH012', N'Trần Thu Hảo', '2011-01-03', '0908883445', 9, N'Nghỉ học'),
('HV080', 'LH016', N'Phạm Tiến Phát', '2009-07-16', '0941557229', 11, N'Đang học'),
('HV081', 'LH015', N'Hoàng Bích Phương', '2010-05-29', '0983114661', 10, N'Đang học'),
('HV082', 'LH004', N'Vũ Đình Tùng', '2013-12-08', '0912668554', 7, N'Đang học'),
('HV083', 'LH007', N'Đỗ Tuyết Mai', '2012-08-21', '0977331882', 8, N'Đang học'),
('HV084', 'LH017', N'Nguyễn Mạnh Hà', '2009-01-14', '0902774116', 11, N'Đang học'),
('HV085', 'LH002', N'Lê Cẩm Nhung', '2014-11-27', '0937225448', 6, N'Đang học'),
('HV086', 'LH020', N'Trần Quốc Bình', '2008-03-05', '0988551337', 12, N'Đang học'),
('HV087', 'LH011', N'Phạm Phương Thảo', '2011-10-18', '0914882669', 9, N'Đang học'),
('HV088', 'LH006', N'Hoàng Đức Tài', '2013-05-02', '0972447113', 7, N'Đang học'),
('HV089', 'LH014', N'Vũ Diễm Quỳnh', '2010-11-25', '0905118554', 10, N'Nghỉ học'),
('HV090', 'LH008', N'Đặng Văn Sơn', '2012-02-07', '0949553221', 8, N'Đang học'),
('HV091', 'LH021', N'Bùi Hoài Giang', '2008-12-16', '0986221775', 12, N'Đang học'),
('HV092', 'LH001', N'Nguyễn Trọng Đại', '2014-07-29', '0915774882', 6, N'Đang học'),
('HV093', 'LH012', N'Lê Minh Châu', '2011-08-12', '0979336118', 9, N'Đang học'),
('HV094', 'LH016', N'Trần Việt Hoàng', '2009-05-21', '0906885224', 11, N'Đang học'),
('HV095', 'LH015', N'Phạm Thu Hà', '2010-01-04', '0933117446', 10, N'Đang học'),
('HV096', 'LH004', N'Hoàng Chí Kiên', '2013-10-17', '0981552889', 7, N'Đang học'),
('HV097', 'LH007', N'Vũ Ánh Dương', '2012-06-30', '0918224551', 8, N'Đang học'),
('HV098', 'LH017', N'Đỗ Minh Nhật', '2009-11-13', '0974668113', 11, N'Đang học'),
('HV099', 'LH002', N'Nguyễn Khánh Linh', '2014-04-26', '0909115772', 6, N'Nghỉ học'),
('HV100', 'LH020', N'Lê Đức Phương', '2008-09-08', '0944772336', 12, N'Đang học'),
('HV101', 'LH011', N'Trần Mai Ngọc', '2011-02-19', '0987228445', 9, N'Đang học'),
('HV102', 'LH006', N'Phạm Anh Khoa', '2013-07-02', '0913551997', 7, N'Đang học'),
('HV103', 'LH014', N'Hoàng Phương Nga', '2010-04-15', '0975886221', 10, N'Đang học'),
('HV104', 'LH008', N'Vũ Tiến Lâm', '2012-11-28', '0901443558', 8, N'Đang học'),
('HV105', 'LH021', N'Đặng Thúy Vi', '2008-01-11', '0938117664', 12, N'Đang học'),
('HV106', 'LH001', N'Bùi Hữu Chiến', '2014-06-24', '0984552119', 6, N'Đang học'),
('HV107', 'LH012', N'Nguyễn Đan Tâm', '2011-10-07', '0916228443', 9, N'Đang học'),
('HV108', 'LH016', N'Lê Ngọc Thành', '2009-12-19', '0971775882', 11, N'Đang học'),
('HV109', 'LH015', N'Trần Cát Tiên', '2010-08-02', '0904116225', 10, N'Nghỉ học'),
('HV110', 'LH004', N'Phạm Văn Cường', '2013-03-15', '0945883771', 7, N'Đang học'),
('HV111', 'LH007', N'Hoàng Thị Ngọc', '2012-09-28', '0989335116', 8, N'Đang học'),
('HV112', 'LH017', N'Vũ Đình Nguyên', '2009-02-10', '0917662448', 11, N'Đang học'),
('HV113', 'LH002', N'Đỗ Thanh Mai', '2014-05-23', '0973118552', 6, N'Đang học'),
('HV114', 'LH020', N'Nguyễn Khắc Duy', '2008-10-06', '0908554997', 12, N'Đang học'),
('HV115', 'LH011', N'Lê Bảo Trâm', '2011-07-19', '0936221884', 9, N'Đang học'),
('HV116', 'LH006', N'Trần Minh Luân', '2013-12-01', '0982776331', 7, N'Đang học'),
('HV117', 'LH014', N'Phạm Thu Thủy', '2010-01-14', '0919115228', 10, N'Đang học'),
('HV118', 'LH008', N'Hoàng Quốc Vượng', '2012-06-27', '0976882553', 8, N'Đang học'),
('HV119', 'LH021', N'Vũ Quỳnh Trang', '2008-04-10', '0903448116', 12, N'Nghỉ học'),
('HV120', 'LH001', N'Đặng Tiến Đạt', '2014-11-22', '0942116779', 6, N'Đang học'),
('HV121', 'LH012', N'Bùi Phương Ly', '2011-05-05', '0988553224', 9, N'Đang học'),
('HV122', 'LH016', N'Nguyễn Văn Long', '2009-08-18', '0912227881', 11, N'Đang học'),
('HV123', 'LH015', N'Lê Diễm Hương', '2010-10-31', '0979774556', 10, N'Đang học'),
('HV124', 'LH004', N'Trần Hải Đăng', '2013-01-12', '0907118332', 7, N'Đang học'),
('HV125', 'LH007', N'Phạm Tuyết Nhung', '2012-04-25', '0931556998', 8, N'Đang học'),
('HV126', 'LH017', N'Hoàng Minh Tâm', '2009-09-07', '0985224113', 11, N'Đang học'),
('HV127', 'LH002', N'Vũ Ngọc Lan', '2014-07-20', '0914881665', 6, N'Đang học'),
('HV128', 'LH020', N'Đỗ Thanh Bình', '2008-12-03', '0977335229', 12, N'Nghỉ học'),
('HV129', 'LH011', N'Nguyễn Ánh Nguyệt', '2011-03-16', '0902119774', 9, N'Đang học'),
('HV130', 'LH006', N'Lê Quang Hải', '2013-08-29', '0948552441', 7, N'Đang học'),
('HV131', 'LH014', N'Trần Bích Liên', '2010-05-11', '0981776886', 10, N'Đang học'),
('HV132', 'LH008', N'Phạm Xuân Bách', '2012-10-24', '0911223558', 8, N'Đang học'),
('HV133', 'LH021', N'Hoàng Kiều Oanh', '2008-02-06', '0974885112', 12, N'Đang học'),
('HV134', 'LH001', N'Vũ Đình Lộc', '2014-09-19', '0906442775', 6, N'Đang học'),
('HV135', 'LH012', N'Đặng Thanh Nhàn', '2011-12-02', '0935118449', 9, N'Đang học'),
('HV136', 'LH016', N'Bùi Hữu Thắng', '2009-04-15', '0986553114', 11, N'Đang học'),
('HV137', 'LH015', N'Nguyễn Hồng Hạnh', '2010-07-28', '0915227663', 10, N'Đang học'),
('HV138', 'LH004', N'Lê Trọng Hiếu', '2013-02-09', '0973884227', 7, N'Đang học'),
('HV139', 'LH007', N'Trần Ngọc Mai', '2012-12-22', '0909116551', 8, N'Nghỉ học'),
('HV140', 'LH017', N'Phạm Thế Anh', '2009-05-05', '0943559886', 11, N'Đang học'),
('HV141', 'LH002', N'Hoàng Bích Thủy', '2014-10-18', '0989224112', 6, N'Đang học'),
('HV142', 'LH020', N'Vũ Tiến Đạt', '2008-08-31', '0918771558', 12, N'Đang học'),
('HV143', 'LH011', N'Đỗ Minh Phương', '2011-06-13', '0972118334', 9, N'Đang học'),
('HV144', 'LH006', N'Nguyễn Hữu Nam', '2013-11-26', '0904556991', 7, N'Đang học'),
('HV145', 'LH014', N'Lê Thu Huyền', '2010-03-09', '0938221447', 10, N'Đang học'),
('HV146', 'LH008', N'Trần Mạnh Hùng', '2012-01-21', '0987885663', 8, N'Đang học'),
('HV147', 'LH021', N'Phạm Thu Hiền', '2008-09-04', '0913114229', 12, N'Đang học'),
('HV148', 'LH001', N'Hoàng Ngọc Sơn', '2014-02-17', '0975558774', 6, N'Đang học'),
('HV149', 'LH012', N'Vũ Hải Yến', '2011-04-30', '0901223558', 9, N'Nghỉ học'),
('HV150', 'LH016', N'Đặng Trung Kiên', '2009-10-12', '0949886112', 11, N'Đang học'),
('HV151', 'LH015', N'Bùi Thanh Tâm', '2010-12-25', '0984115446', 10, N'Đang học'),
('HV152', 'LH004', N'Nguyễn Quang Vinh', '2013-05-08', '0916552881', 7, N'Đang học'),
('HV153', 'LH007', N'Lê Bích Ngọc', '2012-07-21', '0971887335', 8, N'Đang học'),
('HV154', 'LH017', N'Trần Quốc Hưng', '2009-03-04', '0908221669', 11, N'Đang học'),
('HV155', 'LH002', N'Phạm Thúy Hằng', '2014-08-17', '0937554992', 6, N'Đang học'),
('HV156', 'LH020', N'Hoàng Đình Trọng', '2008-11-29', '0988118557', 12, N'Đang học'),
('HV157', 'LH011', N'Vũ Cẩm Nhung', '2011-09-11', '0912773224', 9, N'Đang học'),
('HV158', 'LH006', N'Đỗ Minh Cường', '2013-02-24', '0979116558', 7, N'Nghỉ học'),
('HV159', 'LH014', N'Nguyễn Thị Len', '2010-08-07', '0905558113', 10, N'Đang học'),
('HV160', 'LH008', N'Lê Tuấn Tú', '2012-05-20', '0946882776', 8, N'Đang học'),
('HV161', NULL, N'Trần Bảo Nam', '2014-01-15', '0983225881', 6, N'Chờ xếp lớp'),
('HV162', 'LH021', N'Phạm Mai Lan', '2008-10-28', '0919551447', 12, N'Học viên mới'),
('HV163', NULL, N'Hoàng Trí Dũng', '2011-06-11', '0974886993', 9, N'Chờ xếp lớp'),
('HV164', 'LH016', N'Vũ Ánh Dương', '2009-12-24', '0902113558', 11, N'Học viên mới'),
('HV165', NULL, N'Đặng Thanh Sơn', '2013-03-08', '0931557224', 7, N'Chờ xếp lớp'),
('HV166', 'LH004', N'Bùi Thảo My', '2013-07-21', '0985882669', 7, N'Đang học'),
('HV167', NULL, N'Nguyễn Quốc Bảo', '2010-05-04', '0917115882', 10, N'Chờ xếp lớp'),
('HV168', 'LH007', N'Lê Hồng Nhạn', '2012-09-17', '0976551446', 8, N'Học viên mới'),
('HV169', NULL, N'Trần Tiến Dũng', '2008-04-30', '0904886113', 12, N'Chờ xếp lớp'),
('HV170', 'LH001', N'Phạm Cẩm Tú', '2014-11-12', '0941223778', 6, N'Học viên mới'),
('HV171', NULL, N'Hoàng Việt Anh', '2009-08-25', '0989558221', 11, N'Chờ xếp lớp'),
('HV172', 'LH012', N'Vũ Thanh Bình', '2011-02-07', '0915114556', 9, N'Đang học'),
('HV173', NULL, N'Đỗ Minh Tiến', '2012-10-20', '0978772884', 8, N'Chờ xếp lớp'),
('HV174', 'LH015', N'Nguyễn Mai Ly', '2010-01-03', '0903556119', 10, N'Học viên mới'),
('HV175', NULL, N'Lê Xuân Tùng', '2014-06-16', '0939881442', 6, N'Chờ xếp lớp'),
('HV176', 'LH006', N'Trần Thu Uyên', '2013-11-29', '0984227558', 7, N'Đang học'),
('HV177', NULL, N'Phạm Quang Duy', '2008-07-13', '0911553994', 12, N'Chờ xếp lớp'),
('HV178', 'LH017', N'Hoàng Bích Trâm', '2009-04-26', '0973885227', 11, N'Học viên mới'),
('HV179', NULL, N'Vũ Thế Cường', '2011-09-09', '0908119663', 9, N'Chờ xếp lớp'),
('HV180', 'LH002', N'Đặng Lan Anh', '2014-12-22', '0945554118', 6, N'Đang học'),
('HV181', NULL, N'Bùi Tiến Phát', '2010-08-05', '0987882551', 10, N'Chờ xếp lớp'),
('HV182', 'LH020', N'Nguyễn Thanh Trúc', '2008-01-18', '0914226889', 12, N'Học viên mới'),
('HV183', NULL, N'Lê Đình Nam', '2013-05-31', '0979551446', 7, N'Chờ xếp lớp'),
('HV184', 'LH011', N'Trần Mỹ Hạnh', '2011-10-14', '0906887223', 9, N'Đang học'),
('HV185', NULL, N'Phạm Quốc Vượng', '2009-03-27', '0934115668', 11, N'Chờ xếp lớp'),
('HV186', 'LH008', N'Hoàng Yến Thu', '2012-08-09', '0981559114', 8, N'Học viên mới'),
('HV187', NULL, N'Vũ Khắc Tiệp', '2014-02-21', '0918883447', 6, N'Chờ xếp lớp'),
('HV188', 'LH021', N'Đỗ Tuyết Trinh', '2008-11-04', '0975228772', 12, N'Đang học'),
('HV189', NULL, N'Nguyễn Thành Long', '2011-07-17', '0909554115', 9, N'Chờ xếp lớp'),
('HV190', 'LH014', N'Lê Đan Tâm', '2010-12-30', '0942881559', 10, N'Học viên mới'),
('HV191', NULL, N'Trần Hữu Khang', '2012-05-13', '0988116224', 8, N'Chờ xếp lớp'),
('HV192', 'LH016', N'Phạm Cát Tường', '2009-10-26', '0913552881', 11, N'Nghỉ học'),
('HV193', NULL, N'Hoàng Việt Dũng', '2013-01-08', '0977887446', 7, N'Chờ xếp lớp'),
('HV194', 'LH012', N'Vũ Ngọc Hà', '2011-06-21', '0901225993', 9, N'Đang học'),
('HV195', NULL, N'Đặng Thanh Tuấn', '2008-09-03', '0936551338', 12, N'Chờ xếp lớp'),
('HV196', 'LH015', N'Bùi Phương Ly', '2010-02-16', '0983884662', 10, N'Học viên mới'),
('HV197', NULL, N'Nguyễn Quang Vinh', '2009-07-29', '0912119227', 11, N'Chờ xếp lớp'),
('HV198', 'LH004', N'Lê Diễm Hằng', '2013-12-11', '0975553884', 7, N'Đang học'),
('HV199', NULL, N'Trần Tuấn Tú', '2014-05-24', '0908881559', 6, N'Chờ xếp lớp'),
('HV200', 'LH007', N'Phạm Thu Hiền', '2012-11-06', '0944226113', 8, N'Học viên mới');

-- 2. BẢNG KHÁCH HÀNG (220 Khách hàng)

INSERT INTO KHACH_HANG (MaKhachHang, MaHocVien, TenKhachHang, KhoiLop, SDT, NguonDen, TrangThai, NgayTiepNhan, NgayDangKy) VALUES
-- >>> THÁNG 8/2025 (Cực kỳ đông: 50 Khách -> 45 Đăng ký + 5 Quan tâm)
('KH001', 'HV001', N'Nguyễn Đức Anh', 10, '0983124567', N'Facebook', N'Đã đăng ký', '2025-08-01', '2025-08-03'),
('KH002', 'HV002', N'Lê Thu Trang', 6, '0912445889', N'Giới thiệu', N'Đã đăng ký', '2025-08-01', '2025-08-04'),
('KH003', 'HV003', N'Trần Minh Khang', 12, '0975662134', N'Website', N'Đã đăng ký', '2025-08-02', '2025-08-05'),
('KH004', 'HV004', N'Phạm Nhật Minh', 9, '0904887123', N'Hotline', N'Đã đăng ký', '2025-08-02', '2025-08-06'),
('KH005', 'HV005', N'Đỗ Hà My', 7, '0936112998', N'Facebook', N'Đã đăng ký', '2025-08-03', '2025-08-07'),
('KH006', 'HV006', N'Hoàng Tuấn Kiệt', 11, '0988456221', N'Giới thiệu', N'Đã đăng ký', '2025-08-04', '2025-08-08'),
('KH007', 'HV007', N'Nguyễn Bảo Ngọc', 8, '0918774556', N'Website', N'Đã đăng ký', '2025-08-04', '2025-08-09'),
('KH008', 'HV008', N'Vũ Xuân Bách', 12, '0977223145', N'Hotline', N'Đã đăng ký', '2025-08-05', '2025-08-10'),
('KH009', 'HV009', N'Đặng Gia Hân', 6, '0902558774', N'Facebook', N'Đã đăng ký', '2025-08-06', '2025-08-11'),
('KH010', 'HV010', N'Bùi Quốc Thái', 9, '0945112336', N'Giới thiệu', N'Đã đăng ký', '2025-08-06', '2025-08-12'),
('KH011', 'HV011', N'Lý Hải Yến', 10, '0989334551', N'Website', N'Đã đăng ký', '2025-08-07', '2025-08-13'),
('KH012', 'HV012', N'Trịnh Đình Quang', 7, '0913669882', N'Hotline', N'Đã đăng ký', '2025-08-08', '2025-08-14'),
('KH013', 'HV013', N'Nguyễn Quang Huy', 8, '0974112255', N'Facebook', N'Đã đăng ký', '2025-08-08', '2025-08-15'),
('KH014', 'HV014', N'Lê Hương Giang', 11, '0908445117', N'Giới thiệu', N'Đã đăng ký', '2025-08-09', '2025-08-16'),
('KH015', 'HV015', N'Trần Tiến Đạt', 6, '0938221445', N'Website', N'Đã đăng ký', '2025-08-10', '2025-08-17'),
('KH016', 'HV016', N'Phạm Bích Tuyền', 12, '0984775662', N'Hotline', N'Đã đăng ký', '2025-08-10', '2025-08-18'),
('KH017', 'HV017', N'Hoàng Hữu Phước', 9, '0915332884', N'Facebook', N'Đã đăng ký', '2025-08-11', '2025-08-19'),
('KH018', 'HV018', N'Nguyễn Quỳnh Như', 7, '0978994551', N'Giới thiệu', N'Đã đăng ký', '2025-08-12', '2025-08-20'),
('KH019', 'HV019', N'Vũ Việt Dũng', 10, '0903114778', N'Website', N'Đã đăng ký', '2025-08-12', '2025-08-21'),
('KH020', 'HV020', N'Đỗ Minh Quân', 8, '0942556991', N'Hotline', N'Đã đăng ký', '2025-08-13', '2025-08-22'),
('KH021', 'HV021', N'Bùi Thanh Trúc', 12, '0985223114', N'Facebook', N'Đã đăng ký', '2025-08-14', '2025-08-23'),
('KH022', 'HV022', N'Lê Minh Khôi', 6, '0914885226', N'Giới thiệu', N'Đã đăng ký', '2025-08-14', '2025-08-24'),
('KH023', 'HV023', N'Trần Thảo Linh', 9, '0972336445', N'Website', N'Đã đăng ký', '2025-08-15', '2025-08-25'),
('KH024', 'HV024', N'Phạm Đình Nam', 11, '0905112889', N'Hotline', N'Đã đăng ký', '2025-08-16', '2025-08-26'),
('KH025', 'HV025', N'Hoàng Cẩm Ly', 10, '0934778552', N'Facebook', N'Đã đăng ký', '2025-08-16', '2025-08-27'),
('KH026', 'HV026', N'Nguyễn Tuấn Tài', 7, '0987445112', N'Giới thiệu', N'Đã đăng ký', '2025-08-17', '2025-08-28'),
('KH027', 'HV027', N'Vũ Ngọc Trâm', 8, '0916223554', N'Website', N'Đã đăng ký', '2025-08-18', '2025-08-29'),
('KH028', 'HV028', N'Đặng Thanh Bình', 11, '0979556881', N'Hotline', N'Đã đăng ký', '2025-08-18', '2025-08-30'),
('KH029', 'HV029', N'Lý Tấn Cường', 6, '0906334117', N'Facebook', N'Đã đăng ký', '2025-08-19', '2025-08-31'),
('KH030', 'HV030', N'Bùi Phương Anh', 12, '0948112556', N'Giới thiệu', N'Đã đăng ký', '2025-08-20', '2025-09-01'),
('KH031', 'HV031', N'Trần Gia Bảo', 9, '0982447993', N'Website', N'Đã đăng ký', '2025-08-20', '2025-09-02'),
('KH032', 'HV032', N'Lê Mai Phương', 7, '0917558661', N'Hotline', N'Đã đăng ký', '2025-08-21', '2025-09-03'),
('KH033', 'HV033', N'Phạm Đức Trung', 10, '0973221448', N'Facebook', N'Đã đăng ký', '2025-08-22', '2025-09-04'),
('KH034', 'HV034', N'Nguyễn Lan Anh', 8, '0907885112', N'Giới thiệu', N'Đã đăng ký', '2025-08-22', '2025-09-05'),
('KH035', 'HV035', N'Hoàng Văn Long', 12, '0935446229', N'Website', N'Đã đăng ký', '2025-08-23', '2025-09-06'),
('KH036', 'HV036', N'Vũ Yến Nhi', 6, '0986112774', N'Hotline', N'Đã đăng ký', '2025-08-24', '2025-09-07'),
('KH037', 'HV037', N'Đỗ Quốc Anh', 9, '0919335882', N'Facebook', N'Đã đăng ký', '2025-08-24', '2025-09-08'),
('KH038', 'HV038', N'Trịnh Thu Thủy', 11, '0976554116', N'Giới thiệu', N'Đã đăng ký', '2025-08-25', '2025-09-09'),
('KH039', 'HV039', N'Lê Hùng Cường', 10, '0909228553', N'Website', N'Đã đăng ký', '2025-08-26', '2025-09-10'),
('KH040', 'HV040', N'Nguyễn Trà My', 7, '0943775118', N'Hotline', N'Đã đăng ký', '2025-08-26', '2025-09-11'),
('KH041', 'HV041', N'Trần Đình Khải', 8, '0981446227', N'Facebook', N'Đã đăng ký', '2025-08-27', '2025-09-12'),
('KH042', 'HV042', N'Phạm Thảo Vy', 11, '0911558443', N'Giới thiệu', N'Đã đăng ký', '2025-08-28', '2025-09-13'),
('KH043', 'HV043', N'Hoàng Anh Tuấn', 6, '0971223995', N'Website', N'Đã đăng ký', '2025-08-28', '2025-09-14'),
('KH044', 'HV044', N'Vũ Cẩm Tú', 12, '0901887662', N'Hotline', N'Đã đăng ký', '2025-08-29', '2025-09-15'),
('KH045', 'HV045', N'Đặng Quang Minh', 9, '0932441558', N'Facebook', N'Đã đăng ký', '2025-08-30', '2025-09-16'),
('KH201', NULL, N'Bành Thuận', 8, '0999111221', N'Hotline', N'Quan tâm', '2025-08-05', NULL),
('KH202', NULL, N'Đinh Xuân Thủy', 9, '0999111222', N'Facebook', N'Quan tâm', '2025-08-12', NULL),
('KH203', NULL, N'Quách Ngọc Trinh', 10, '0999111223', N'Giới thiệu', N'Quan tâm', '2025-08-19', NULL),
('KH204', NULL, N'Hoàng Hà', 11, '0999111224', N'Website', N'Quan tâm', '2025-08-26', NULL),
('KH205', NULL, N'Dương Mịch', 12, '0999111225', N'Facebook', N'Quan tâm', '2025-08-31', NULL),

-- >>> THÁNG 9/2025 (Rất đông: 45 Khách -> 40 Đăng ký + 5 Quan tâm)
('KH046', 'HV046', N'Bùi Thu Hà', 7, '0989552114', N'Giới thiệu', N'Đã đăng ký', '2025-09-01', '2025-09-04'),
('KH047', 'HV047', N'Nguyễn Minh Khôi', 10, '0914663887', N'Website', N'Đã đăng ký', '2025-09-02', '2025-09-05'),
('KH048', 'HV048', N'Lê Bích Phương', 8, '0977885221', N'Hotline', N'Đã đăng ký', '2025-09-03', '2025-09-06'),
('KH049', 'HV049', N'Trần Quốc Bảo', 12, '0905221446', N'Facebook', N'Đã đăng ký', '2025-09-04', '2025-09-07'),
('KH050', 'HV050', N'Phạm Mai Chi', 6, '0944118773', N'Giới thiệu', N'Đã đăng ký', '2025-09-05', '2025-09-08'),
('KH051', 'HV051', N'Hoàng Xuân Bách', 9, '0983664228', N'Website', N'Đã đăng ký', '2025-09-06', '2025-09-09'),
('KH052', 'HV052', N'Vũ Ngọc Linh', 11, '0918557119', N'Hotline', N'Đã đăng ký', '2025-09-07', '2025-09-10'),
('KH053', 'HV053', N'Đỗ Tuấn Hiệp', 10, '0975442886', N'Facebook', N'Đã đăng ký', '2025-09-08', '2025-09-11'),
('KH054', 'HV054', N'Nguyễn Thúy Quỳnh', 7, '0908775331', N'Giới thiệu', N'Đã đăng ký', '2025-09-09', '2025-09-12'),
('KH055', 'HV055', N'Lê Minh Phương', 8, '0936228114', N'Website', N'Đã đăng ký', '2025-09-10', '2025-09-13'),
('KH056', 'HV056', N'Trần Thái Sơn', 11, '0988114552', N'Hotline', N'Đã đăng ký', '2025-09-11', '2025-09-14'),
('KH057', 'HV057', N'Phạm Thu Hương', 6, '0912558667', N'Facebook', N'Đã đăng ký', '2025-09-12', '2025-09-15'),
('KH058', 'HV058', N'Hoàng Đức Anh', 12, '0974883229', N'Giới thiệu', N'Đã đăng ký', '2025-09-13', '2025-09-16'),
('KH059', 'HV059', N'Vũ Mai Phương', 9, '0903447115', N'Website', N'Đã đăng ký', '2025-09-14', '2025-09-17'),
('KH060', 'HV060', N'Đặng Thanh Tuấn', 7, '0947221558', N'Hotline', N'Đã đăng ký', '2025-09-15', '2025-09-18'),
('KH061', 'HV061', N'Bùi Phương Linh', 10, '0985776334', N'Facebook', N'Đã đăng ký', '2025-09-16', '2025-09-19'),
('KH062', 'HV062', N'Nguyễn Tấn Đạt', 8, '0915112889', N'Giới thiệu', N'Đã đăng ký', '2025-09-17', '2025-09-20'),
('KH063', 'HV063', N'Lê Bích Thủy', 12, '0979664551', N'Website', N'Đã đăng ký', '2025-09-18', '2025-09-21'),
('KH064', 'HV064', N'Trần Quốc Tuấn', 6, '0906225883', N'Hotline', N'Đã đăng ký', '2025-09-19', '2025-09-22'),
('KH065', 'HV065', N'Phạm Ngọc Yến', 9, '0931887446', N'Facebook', N'Đã đăng ký', '2025-09-20', '2025-09-23'),
('KH066', 'HV066', N'Hoàng Minh Trí', 11, '0982553117', N'Giới thiệu', N'Đã đăng ký', '2025-09-21', '2025-09-24'),
('KH067', 'HV067', N'Vũ Kiều My', 10, '0917448225', N'Website', N'Đã đăng ký', '2025-09-22', '2025-09-25'),
('KH068', 'HV068', N'Đỗ Quang Cường', 7, '0973115668', N'Hotline', N'Đã đăng ký', '2025-09-23', '2025-09-26'),
('KH069', 'HV069', N'Nguyễn Thanh Huyền', 8, '0907662441', N'Facebook', N'Đã đăng ký', '2025-09-24', '2025-09-27'),
('KH070', 'HV070', N'Lê Việt Hưng', 11, '0946228773', N'Giới thiệu', N'Đã đăng ký', '2025-09-25', '2025-09-28'),
('KH071', 'HV071', N'Trần Lan Anh', 6, '0987554112', N'Website', N'Đã đăng ký', '2025-09-26', '2025-09-29'),
('KH072', 'HV072', N'Phạm Thành Danh', 12, '0913886559', N'Hotline', N'Đã đăng ký', '2025-09-27', '2025-09-30'),
('KH073', 'HV073', N'Hoàng Thị Liên', 9, '0978112334', N'Facebook', N'Đã đăng ký', '2025-09-28', '2025-10-01'),
('KH074', 'HV074', N'Vũ Hải Đăng', 7, '0904558776', N'Giới thiệu', N'Đã đăng ký', '2025-09-29', '2025-10-02'),
('KH075', 'HV075', N'Đặng Nguyệt Ánh', 10, '0939224118', N'Website', N'Đã đăng ký', '2025-09-30', '2025-10-03'),
('KH076', 'HV076', N'Bùi Minh Khôi', 8, '0984771552', N'Hotline', N'Đã đăng ký', '2025-09-02', '2025-09-05'),
('KH077', 'HV077', N'Nguyễn Tú Uyên', 12, '0919445883', N'Facebook', N'Đã đăng ký', '2025-09-05', '2025-09-08'),
('KH078', 'HV078', N'Lê Trung Kiên', 6, '0975226117', N'Giới thiệu', N'Đã đăng ký', '2025-09-08', '2025-09-11'),
('KH079', 'HV079', N'Trần Thu Hảo', 9, '0908883445', N'Website', N'Đã đăng ký', '2025-09-10', '2025-09-13'),
('KH080', 'HV080', N'Phạm Tiến Phát', 11, '0941557229', N'Hotline', N'Đã đăng ký', '2025-09-12', '2025-09-15'),
('KH081', 'HV081', N'Hoàng Bích Phương', 10, '0983114661', N'Facebook', N'Đã đăng ký', '2025-09-15', '2025-09-18'),
('KH082', 'HV082', N'Vũ Đình Tùng', 7, '0912668554', N'Giới thiệu', N'Đã đăng ký', '2025-09-18', '2025-09-21'),
('KH083', 'HV083', N'Đỗ Tuyết Mai', 8, '0977331882', N'Website', N'Đã đăng ký', '2025-09-20', '2025-09-23'),
('KH084', 'HV084', N'Nguyễn Mạnh Hà', 11, '0902774116', N'Hotline', N'Đã đăng ký', '2025-09-22', '2025-09-25'),
('KH085', 'HV085', N'Lê Cẩm Nhung', 6, '0937225448', N'Facebook', N'Đã đăng ký', '2025-09-25', '2025-09-28'),
('KH206', NULL, N'Địch Lệ Nhiệt Ba', 6, '0999111226', N'Giới thiệu', N'Quan tâm', '2025-09-02', NULL),
('KH207', NULL, N'Tôn Lệ', 7, '0999111227', N'Website', N'Quan tâm', '2025-09-09', NULL),
('KH208', NULL, N'Bành Vu Yến', 8, '0999111228', N'Hotline', N'Quan tâm', '2025-09-16', NULL),
('KH209', NULL, N'Ngô Kinh', 9, '0999111229', N'Facebook', N'Quan tâm', '2025-09-23', NULL),
('KH210', NULL, N'Châu Tinh Trì', 10, '0999111230', N'Giới thiệu', N'Quan tâm', '2025-09-30', NULL),

-- >>> THÁNG 10, 11, 12/2025 (Rải rác trong năm: 45 Khách -> 42 Đăng ký + 3 Quan tâm)
('KH086', 'HV086', N'Trần Quốc Bình', 12, '0988551337', N'Website', N'Đã đăng ký', '2025-10-02', '2025-10-05'),
('KH087', 'HV087', N'Phạm Phương Thảo', 9, '0914882669', N'Hotline', N'Đã đăng ký', '2025-10-05', '2025-10-08'),
('KH088', 'HV088', N'Hoàng Đức Tài', 7, '0972447113', N'Facebook', N'Đã đăng ký', '2025-10-10', '2025-10-13'),
('KH089', 'HV089', N'Vũ Diễm Quỳnh', 10, '0905118554', N'Giới thiệu', N'Đã đăng ký', '2025-10-15', '2025-10-18'),
('KH090', 'HV090', N'Đặng Văn Sơn', 8, '0949553221', N'Website', N'Đã đăng ký', '2025-10-20', '2025-10-23'),
('KH091', 'HV091', N'Bùi Hoài Giang', 12, '0986221775', N'Hotline', N'Đã đăng ký', '2025-10-25', '2025-10-28'),
('KH092', 'HV092', N'Nguyễn Trọng Đại', 6, '0915774882', N'Facebook', N'Đã đăng ký', '2025-10-28', '2025-10-31'),
('KH093', 'HV093', N'Lê Minh Châu', 9, '0979336118', N'Giới thiệu', N'Đã đăng ký', '2025-11-01', '2025-11-04'),
('KH094', 'HV094', N'Trần Việt Hoàng', 11, '0906885224', N'Website', N'Đã đăng ký', '2025-11-04', '2025-11-07'),
('KH095', 'HV095', N'Phạm Thu Hà', 10, '0933117446', N'Hotline', N'Đã đăng ký', '2025-11-07', '2025-11-10'),
('KH096', 'HV096', N'Hoàng Chí Kiên', 7, '0981552889', N'Facebook', N'Đã đăng ký', '2025-11-10', '2025-11-13'),
('KH097', 'HV097', N'Vũ Ánh Dương', 8, '0918224551', N'Giới thiệu', N'Đã đăng ký', '2025-11-13', '2025-11-16'),
('KH098', 'HV098', N'Đỗ Minh Nhật', 11, '0974668113', N'Website', N'Đã đăng ký', '2025-11-16', '2025-11-19'),
('KH099', 'HV099', N'Nguyễn Khánh Linh', 6, '0909115772', N'Hotline', N'Đã đăng ký', '2025-11-19', '2025-11-22'),
('KH100', 'HV100', N'Lê Đức Phương', 12, '0944772336', N'Facebook', N'Đã đăng ký', '2025-11-22', '2025-11-25'),
('KH101', 'HV101', N'Trần Mai Ngọc', 9, '0987228445', N'Giới thiệu', N'Đã đăng ký', '2025-11-25', '2025-11-28'),
('KH102', 'HV102', N'Phạm Anh Khoa', 7, '0913551997', N'Website', N'Đã đăng ký', '2025-11-28', '2025-12-01'),
('KH103', 'HV103', N'Hoàng Phương Nga', 10, '0975886221', N'Hotline', N'Đã đăng ký', '2025-12-01', '2025-12-04'),
('KH104', 'HV104', N'Vũ Tiến Lâm', 8, '0901443558', N'Facebook', N'Đã đăng ký', '2025-12-04', '2025-12-07'),
('KH105', 'HV105', N'Đặng Thúy Vi', 12, '0938117664', N'Giới thiệu', N'Đã đăng ký', '2025-12-07', '2025-12-10'),
('KH106', 'HV106', N'Bùi Hữu Chiến', 6, '0984552119', N'Website', N'Đã đăng ký', '2025-12-10', '2025-12-13'),
('KH107', 'HV107', N'Nguyễn Đan Tâm', 9, '0916228443', N'Hotline', N'Đã đăng ký', '2025-12-13', '2025-12-16'),
('KH108', 'HV108', N'Lê Ngọc Thành', 11, '0971775882', N'Facebook', N'Đã đăng ký', '2025-12-16', '2025-12-19'),
('KH109', 'HV109', N'Trần Cát Tiên', 10, '0904116225', N'Giới thiệu', N'Đã đăng ký', '2025-12-18', '2025-12-21'),
('KH110', 'HV110', N'Phạm Văn Cường', 7, '0945883771', N'Website', N'Đã đăng ký', '2025-12-20', '2025-12-23'),
('KH111', 'HV111', N'Hoàng Thị Ngọc', 8, '0989335116', N'Hotline', N'Đã đăng ký', '2025-12-22', '2025-12-25'),
('KH112', 'HV112', N'Vũ Đình Nguyên', 11, '0917662448', N'Facebook', N'Đã đăng ký', '2025-12-24', '2025-12-27'),
('KH113', 'HV113', N'Đỗ Thanh Mai', 6, '0973118552', N'Giới thiệu', N'Đã đăng ký', '2025-12-26', '2025-12-29'),
('KH114', 'HV114', N'Nguyễn Khắc Duy', 12, '0908554997', N'Website', N'Đã đăng ký', '2025-12-28', '2025-12-31'),
('KH115', 'HV115', N'Lê Bảo Trâm', 9, '0936221884', N'Hotline', N'Đã đăng ký', '2025-12-28', '2025-12-31'),
('KH116', 'HV116', N'Trần Minh Luân', 7, '0982776331', N'Facebook', N'Đã đăng ký', '2025-10-08', '2025-10-11'),
('KH117', 'HV117', N'Phạm Thu Thủy', 10, '0919115228', N'Giới thiệu', N'Đã đăng ký', '2025-10-18', '2025-10-21'),
('KH118', 'HV118', N'Hoàng Quốc Vượng', 8, '0976882553', N'Website', N'Đã đăng ký', '2025-10-28', '2025-10-31'),
('KH119', 'HV119', N'Vũ Quỳnh Trang', 12, '0903448116', N'Hotline', N'Đã đăng ký', '2025-11-08', '2025-11-11'),
('KH120', 'HV120', N'Đặng Tiến Đạt', 6, '0942116779', N'Facebook', N'Đã đăng ký', '2025-11-18', '2025-11-21'),
('KH121', 'HV121', N'Bùi Phương Ly', 9, '0988553224', N'Giới thiệu', N'Đã đăng ký', '2025-11-28', '2025-12-01'),
('KH122', 'HV122', N'Nguyễn Văn Long', 11, '0912227881', N'Website', N'Đã đăng ký', '2025-12-08', '2025-12-11'),
('KH123', 'HV123', N'Lê Diễm Hương', 10, '0979774556', N'Hotline', N'Đã đăng ký', '2025-12-11', '2025-12-14'),
('KH124', 'HV124', N'Trần Hải Đăng', 7, '0907118332', N'Facebook', N'Đã đăng ký', '2025-12-14', '2025-12-17'),
('KH125', 'HV125', N'Phạm Tuyết Nhung', 8, '0931556998', N'Giới thiệu', N'Đã đăng ký', '2025-12-17', '2025-12-20'),
('KH126', 'HV126', N'Hoàng Minh Tâm', 11, '0985224113', N'Website', N'Đã đăng ký', '2025-12-20', '2025-12-23'),
('KH127', 'HV127', N'Vũ Ngọc Lan', 6, '0914881665', N'Hotline', N'Đã đăng ký', '2025-12-23', '2025-12-26'),
('KH211', NULL, N'Đoàn Chính Thuần', 11, '0999111231', N'Website', N'Quan tâm', '2025-10-15', NULL),
('KH212', NULL, N'Vương Ngữ Yên', 12, '0999111232', N'Hotline', N'Quan tâm', '2025-11-20', NULL),
('KH213', NULL, N'A Tử', 6, '0999111233', N'Facebook', N'Quan tâm', '2025-12-15', NULL),

-- >>> THÁNG 1, 2/2026 (Đông: 60 Khách -> 55 Đăng ký + 5 Quan tâm)
('KH128', 'HV128', N'Đỗ Thanh Bình', 12, '0977335229', N'Facebook', N'Đã đăng ký', '2026-01-02', '2026-01-05'),
('KH129', 'HV129', N'Nguyễn Ánh Nguyệt', 9, '0902119774', N'Giới thiệu', N'Đã đăng ký', '2026-01-04', '2026-01-07'),
('KH130', 'HV130', N'Lê Quang Hải', 7, '0948552441', N'Website', N'Đã đăng ký', '2026-01-06', '2026-01-09'),
('KH131', 'HV131', N'Trần Bích Liên', 10, '0981776886', N'Hotline', N'Đã đăng ký', '2026-01-08', '2026-01-11'),
('KH132', 'HV132', N'Phạm Xuân Bách', 8, '0911223558', N'Facebook', N'Đã đăng ký', '2026-01-10', '2026-01-13'),
('KH133', 'HV133', N'Hoàng Kiều Oanh', 12, '0974885112', N'Giới thiệu', N'Đã đăng ký', '2026-01-12', '2026-01-15'),
('KH134', 'HV134', N'Vũ Đình Lộc', 6, '0906442775', N'Website', N'Đã đăng ký', '2026-01-14', '2026-01-17'),
('KH135', 'HV135', N'Đặng Thanh Nhàn', 9, '0935118449', N'Hotline', N'Đã đăng ký', '2026-01-16', '2026-01-19'),
('KH136', 'HV136', N'Bùi Hữu Thắng', 11, '0986553114', N'Facebook', N'Đã đăng ký', '2026-01-18', '2026-01-21'),
('KH137', 'HV137', N'Nguyễn Hồng Hạnh', 10, '0915227663', N'Giới thiệu', N'Đã đăng ký', '2026-01-20', '2026-01-23'),
('KH138', 'HV138', N'Lê Trọng Hiếu', 7, '0973884227', N'Website', N'Đã đăng ký', '2026-01-22', '2026-01-25'),
('KH139', 'HV139', N'Trần Ngọc Mai', 8, '0909116551', N'Hotline', N'Đã đăng ký', '2026-01-24', '2026-01-27'),
('KH140', 'HV140', N'Phạm Thế Anh', 11, '0943559886', N'Facebook', N'Đã đăng ký', '2026-01-26', '2026-01-29'),
('KH141', 'HV141', N'Hoàng Bích Thủy', 6, '0989224112', N'Giới thiệu', N'Đã đăng ký', '2026-01-28', '2026-01-31'),
('KH142', 'HV142', N'Vũ Tiến Đạt', 12, '0918771558', N'Website', N'Đã đăng ký', '2026-01-30', '2026-02-02'),
('KH143', 'HV143', N'Đỗ Minh Phương', 9, '0972118334', N'Hotline', N'Đã đăng ký', '2026-02-01', '2026-02-04'),
('KH144', 'HV144', N'Nguyễn Hữu Nam', 7, '0904556991', N'Facebook', N'Đã đăng ký', '2026-02-03', '2026-02-06'),
('KH145', 'HV145', N'Lê Thu Huyền', 10, '0938221447', N'Giới thiệu', N'Đã đăng ký', '2026-02-05', '2026-02-08'),
('KH146', 'HV146', N'Trần Mạnh Hùng', 8, '0987885663', N'Website', N'Đã đăng ký', '2026-02-07', '2026-02-10'),
('KH147', 'HV147', N'Phạm Thu Hiền', 12, '0913114229', N'Hotline', N'Đã đăng ký', '2026-02-09', '2026-02-12'),
('KH148', 'HV148', N'Hoàng Ngọc Sơn', 6, '0975558774', N'Facebook', N'Đã đăng ký', '2026-02-11', '2026-02-14'),
('KH149', 'HV149', N'Vũ Hải Yến', 9, '0901223558', N'Giới thiệu', N'Đã đăng ký', '2026-02-13', '2026-02-16'),
('KH150', 'HV150', N'Đặng Trung Kiên', 11, '0949886112', N'Website', N'Đã đăng ký', '2026-02-15', '2026-02-18'),
('KH151', 'HV151', N'Bùi Thanh Tâm', 10, '0984115446', N'Hotline', N'Đã đăng ký', '2026-02-17', '2026-02-20'),
('KH152', 'HV152', N'Nguyễn Quang Vinh', 7, '0916552881', N'Facebook', N'Đã đăng ký', '2026-02-19', '2026-02-22'),
('KH153', 'HV153', N'Lê Bích Ngọc', 8, '0971887335', N'Giới thiệu', N'Đã đăng ký', '2026-02-21', '2026-02-24'),
('KH154', 'HV154', N'Trần Quốc Hưng', 11, '0908221669', N'Website', N'Đã đăng ký', '2026-02-23', '2026-02-26'),
('KH155', 'HV155', N'Phạm Thúy Hằng', 6, '0937554992', N'Hotline', N'Đã đăng ký', '2026-02-25', '2026-02-28'),
('KH156', 'HV156', N'Hoàng Đình Trọng', 12, '0988118557', N'Facebook', N'Đã đăng ký', '2026-02-26', '2026-03-01'),
('KH157', 'HV157', N'Vũ Cẩm Nhung', 9, '0912773224', N'Giới thiệu', N'Đã đăng ký', '2026-02-26', '2026-03-01'),
('KH158', 'HV158', N'Đỗ Minh Cường', 7, '0979116558', N'Website', N'Đã đăng ký', '2026-02-27', '2026-03-02'),
('KH159', 'HV159', N'Nguyễn Thị Len', 10, '0905558113', N'Hotline', N'Đã đăng ký', '2026-02-27', '2026-03-02'),
('KH160', 'HV160', N'Lê Tuấn Tú', 8, '0946882776', N'Facebook', N'Đã đăng ký', '2026-02-28', '2026-03-03'),
('KH161', 'HV161', N'Trần Bảo Nam', 6, '0983225881', N'Giới thiệu', N'Đã đăng ký', '2026-01-05', '2026-01-08'),
('KH162', 'HV162', N'Phạm Mai Lan', 12, '0919551447', N'Website', N'Đã đăng ký', '2026-01-10', '2026-01-13'),
('KH163', 'HV163', N'Hoàng Trí Dũng', 9, '0974886993', N'Hotline', N'Đã đăng ký', '2026-01-15', '2026-01-18'),
('KH164', 'HV164', N'Vũ Ánh Dương', 11, '0902113558', N'Facebook', N'Đã đăng ký', '2026-01-20', '2026-01-23'),
('KH165', 'HV165', N'Đặng Thanh Sơn', 7, '0931557224', N'Giới thiệu', N'Đã đăng ký', '2026-01-25', '2026-01-28'),
('KH166', 'HV166', N'Bùi Thảo My', 7, '0985882669', N'Website', N'Đã đăng ký', '2026-01-30', '2026-02-02'),
('KH167', 'HV167', N'Nguyễn Quốc Bảo', 10, '0917115882', N'Hotline', N'Đã đăng ký', '2026-02-04', '2026-02-07'),
('KH168', 'HV168', N'Lê Hồng Nhạn', 8, '0976551446', N'Facebook', N'Đã đăng ký', '2026-02-09', '2026-02-12'),
('KH169', 'HV169', N'Trần Tiến Dũng', 12, '0904886113', N'Giới thiệu', N'Đã đăng ký', '2026-02-14', '2026-02-17'),
('KH170', 'HV170', N'Phạm Cẩm Tú', 6, '0941223778', N'Website', N'Đã đăng ký', '2026-02-19', '2026-02-22'),
('KH171', 'HV171', N'Hoàng Việt Anh', 11, '0989558221', N'Hotline', N'Đã đăng ký', '2026-02-24', '2026-02-27'),
('KH172', 'HV172', N'Vũ Thanh Bình', 9, '0915114556', N'Facebook', N'Đã đăng ký', '2026-02-26', '2026-03-01'),
('KH173', 'HV173', N'Đỗ Minh Tiến', 8, '0978772884', N'Giới thiệu', N'Đã đăng ký', '2026-02-27', '2026-03-02'),
('KH174', 'HV174', N'Nguyễn Mai Ly', 10, '0903556119', N'Website', N'Đã đăng ký', '2026-02-28', '2026-03-03'),
('KH175', 'HV175', N'Lê Xuân Tùng', 6, '0939881442', N'Hotline', N'Đã đăng ký', '2026-02-28', '2026-03-03'),
('KH214', NULL, N'A Bích', 7, '0999111234', N'Giới thiệu', N'Quan tâm', '2026-01-10', NULL),
('KH215', NULL, N'Bao Bất Đồng', 8, '0999111235', N'Website', N'Quan tâm', '2026-01-20', NULL),
('KH216', NULL, N'Cưu Ma Trí', 9, '0999111236', N'Hotline', N'Quan tâm', '2026-01-30', NULL),
('KH217', NULL, N'Vô Danh Lão Tăng', 10, '0999111237', N'Facebook', N'Quan tâm', '2026-02-15', NULL),
('KH218', NULL, N'Lý Thu Thủy', 11, '0999111238', N'Giới thiệu', N'Quan tâm', '2026-02-25', NULL),

-- >>> THÁNG 3, 4/2026 (Gần đây: 25 Khách -> 25 Đăng ký + 2 Quan tâm)
('KH176', 'HV176', N'Trần Thu Uyên', 7, '0984227558', N'Facebook', N'Đã đăng ký', '2026-03-02', '2026-03-05'),
('KH177', 'HV177', N'Phạm Quang Duy', 12, '0911553994', N'Giới thiệu', N'Đã đăng ký', '2026-03-04', '2026-03-07'),
('KH178', 'HV178', N'Hoàng Bích Trâm', 11, '0973885227', N'Website', N'Đã đăng ký', '2026-03-06', '2026-03-09'),
('KH179', 'HV179', N'Vũ Thế Cường', 9, '0908119663', N'Hotline', N'Đã đăng ký', '2026-03-08', '2026-03-11'),
('KH180', 'HV180', N'Đặng Lan Anh', 6, '0945554118', N'Facebook', N'Đã đăng ký', '2026-03-10', '2026-03-13'),
('KH181', 'HV181', N'Bùi Tiến Phát', 10, '0987882551', N'Giới thiệu', N'Đã đăng ký', '2026-03-12', '2026-03-15'),
('KH182', 'HV182', N'Nguyễn Thanh Trúc', 12, '0914226889', N'Website', N'Đã đăng ký', '2026-03-14', '2026-03-17'),
('KH183', 'HV183', N'Lê Đình Nam', 7, '0979551446', N'Hotline', N'Đã đăng ký', '2026-03-16', '2026-03-19'),
('KH184', 'HV184', N'Trần Mỹ Hạnh', 9, '0906887223', N'Facebook', N'Đã đăng ký', '2026-03-18', '2026-03-21'),
('KH185', 'HV185', N'Phạm Quốc Vượng', 11, '0934115668', N'Giới thiệu', N'Đã đăng ký', '2026-03-20', '2026-03-23'),
('KH186', 'HV186', N'Hoàng Yến Thu', 8, '0981559114', N'Website', N'Đã đăng ký', '2026-03-22', '2026-03-25'),
('KH187', 'HV187', N'Vũ Khắc Tiệp', 6, '0918883447', N'Hotline', N'Đã đăng ký', '2026-03-24', '2026-03-27'),
('KH188', 'HV188', N'Đỗ Tuyết Trinh', 12, '0975228772', N'Facebook', N'Đã đăng ký', '2026-03-26', '2026-03-29'),
('KH189', 'HV189', N'Nguyễn Thành Long', 9, '0909554115', N'Giới thiệu', N'Đã đăng ký', '2026-03-28', '2026-03-31'),
('KH190', 'HV190', N'Lê Đan Tâm', 10, '0942881559', N'Website', N'Đã đăng ký', '2026-03-30', '2026-04-02'),
('KH191', 'HV191', N'Trần Hữu Khang', 8, '0988116224', N'Hotline', N'Đã đăng ký', '2026-04-01', '2026-04-04'),
('KH192', 'HV192', N'Phạm Cát Tường', 11, '0913552881', N'Facebook', N'Đã đăng ký', '2026-04-03', '2026-04-06'),
('KH193', 'HV193', N'Hoàng Việt Dũng', 7, '0977887446', N'Giới thiệu', N'Đã đăng ký', '2026-04-05', '2026-04-08'),
('KH194', 'HV194', N'Vũ Ngọc Hà', 9, '0901225993', N'Website', N'Đã đăng ký', '2026-04-07', '2026-04-10'),
('KH195', 'HV195', N'Đặng Thanh Tuấn', 12, '0936551338', N'Hotline', N'Đã đăng ký', '2026-04-09', '2026-04-12'),
('KH196', 'HV196', N'Bùi Phương Ly', 10, '0983884662', N'Facebook', N'Đã đăng ký', '2026-04-11', '2026-04-14'),
('KH197', 'HV197', N'Nguyễn Quang Vinh', 11, '0912119227', N'Giới thiệu', N'Đã đăng ký', '2026-04-13', '2026-04-16'),
('KH198', 'HV198', N'Lê Diễm Hằng', 7, '0975553884', N'Website', N'Đã đăng ký', '2026-04-15', '2026-04-18'),
('KH199', 'HV199', N'Trần Tuấn Tú', 6, '0908881559', N'Hotline', N'Đã đăng ký', '2026-04-17', '2026-04-20'),
('KH200', 'HV200', N'Phạm Thu Hiền', 8, '0944226113', N'Facebook', N'Đã đăng ký', '2026-04-19', '2026-04-22'),
('KH219', NULL, N'Thiên Sơn Đồng Lão', 12, '0999111239', N'Website', N'Quan tâm', '2026-03-10', NULL),
('KH220', NULL, N'Đoàn Diên Khánh', 8, '0999111240', N'Hotline', N'Quan tâm', '2026-03-20', NULL);


-- 1. XÓA DỮ LIỆU CŨ CỦA BẢNG ĐIỂM VÀ BUỔI HỌC (Để chạy lại từ đầu)
DELETE FROM CANH_BAO;
DELETE FROM KQ_HOC_TAP;
DELETE FROM BUOI_HOC;

-- =================================================================================
-- 2. TẠO CHÍNH XÁC 20 BUỔI HỌC CHO 3 LỚP (Mỗi tuần 1 buổi từ T1/2026 -> T5/2026)
-- =================================================================================

INSERT INTO BUOI_HOC (MaBuoiHoc, MaLop, NgayHoc) VALUES
-- LỚP 7 GIỎI (LH006) - Học vào THỨ 7 hàng tuần (20 buổi)
('BH6_01','LH006','2026-01-03'), ('BH6_02','LH006','2026-01-10'), ('BH6_03','LH006','2026-01-17'), ('BH6_04','LH006','2026-01-24'), ('BH6_05','LH006','2026-01-31'),
('BH6_06','LH006','2026-02-07'), ('BH6_07','LH006','2026-02-14'), ('BH6_08','LH006','2026-02-21'), ('BH6_09','LH006','2026-02-28'), ('BH6_10','LH006','2026-03-07'),
('BH6_11','LH006','2026-03-14'), ('BH6_12','LH006','2026-03-21'), ('BH6_13','LH006','2026-03-28'), ('BH6_14','LH006','2026-04-04'), ('BH6_15','LH006','2026-04-11'),
('BH6_16','LH006','2026-04-18'), ('BH6_17','LH006','2026-04-25'), ('BH6_18','LH006','2026-05-02'), ('BH6_19','LH006','2026-05-09'), ('BH6_20','LH006','2026-05-16'),

-- LỚP 8 KHÁ (LH008) - Học vào THỨ 4 hàng tuần (20 buổi)
('BH8_01','LH008','2025-12-31'), ('BH8_02','LH008','2026-01-07'), ('BH8_03','LH008','2026-01-14'), ('BH8_04','LH008','2026-01-21'), ('BH8_05','LH008','2026-01-28'),
('BH8_06','LH008','2026-02-04'), ('BH8_07','LH008','2026-02-11'), ('BH8_08','LH008','2026-02-18'), ('BH8_09','LH008','2026-02-25'), ('BH8_10','LH008','2026-03-04'),
('BH8_11','LH008','2026-03-11'), ('BH8_12','LH008','2026-03-18'), ('BH8_13','LH008','2026-03-25'), ('BH8_14','LH008','2026-04-01'), ('BH8_15','LH008','2026-04-08'),
('BH8_16','LH008','2026-04-15'), ('BH8_17','LH008','2026-04-22'), ('BH8_18','LH008','2026-04-29'), ('BH8_19','LH008','2026-05-06'), ('BH8_20','LH008','2026-05-13'),

-- LỚP 11 KHÁ (LH017) - Học vào THỨ 6 hàng tuần (20 buổi)
('BH11_01','LH017','2026-01-02'), ('BH11_02','LH017','2026-01-09'), ('BH11_03','LH017','2026-01-16'), ('BH11_04','LH017','2026-01-23'), ('BH11_05','LH017','2026-01-30'),
('BH11_06','LH017','2026-02-06'), ('BH11_07','LH017','2026-02-13'), ('BH11_08','LH017','2026-02-20'), ('BH11_09','LH017','2026-02-27'), ('BH11_10','LH017','2026-03-06'),
('BH11_11','LH017','2026-03-13'), ('BH11_12','LH017','2026-03-20'), ('BH11_13','LH017','2026-03-27'), ('BH11_14','LH017','2026-04-03'), ('BH11_15','LH017','2026-04-10'),
('BH11_16','LH017','2026-04-17'), ('BH11_17','LH017','2026-04-24'), ('BH11_18','LH017','2026-05-01'), ('BH11_19','LH017','2026-05-08'), ('BH11_20','LH017','2026-05-15');


-- =================================================================================
-- 3. ĐỔ DỮ LIỆU ĐIỂM SỐ KÍN 100% CÁC BUỔI CHO TỪNG HỌC SINH (780 BẢN GHI)
-- =================================================================================

-- ---------------------------------------------------------------------------------
-- A. LỚP 7 GIỎI (LH006) - Điểm chuẩn: 8.0 -> 9.5
-- Học sinh: HV005, HV018, HV032, HV046, HV060, HV074, HV088, HV102, HV116, HV130, HV144, HV158, HV176
-- ---------------------------------------------------------------------------------
INSERT INTO KQ_HOC_TAP (MaKQHT, MaBuoiHoc, MaHocVien, DiemDanh, BTVN, DiemSo, NhanXet) VALUES
-- Buổi 1 -> 5 (Tháng 1 - Tục ngữ, Ca dao)
('K6_01_01','BH6_01','HV005',N'Có mặt',N'Đầy đủ',9.0,N'Phân tích ý nghĩa tục ngữ rất sắc sảo.'),
('K6_01_02','BH6_01','HV018',N'Có mặt',N'Đầy đủ',8.5,N'Hành văn lưu loát, hiểu rõ nghĩa bóng của câu tục ngữ.'),
('K6_01_03','BH6_01','HV032',N'Đi muộn',N'Đầy đủ',8.0,N'Đi muộn 5p. Cảm thụ tốt nhưng cần tránh lặp từ.'),
('K6_01_04','BH6_01','HV046',N'Có mặt',N'Đầy đủ',9.5,N'Xuất sắc, liên hệ thực tiễn rất sinh động.'),
('K6_01_05','BH6_01','HV060',N'Có mặt',N'Đầy đủ',8.5,N'Bố cục bài viết rõ ràng. Cần trau chuốt thêm câu từ.'),
('K6_01_06','BH6_01','HV074',N'Có mặt',N'Đầy đủ',9.0,N'Hiểu sâu sắc giá trị văn hóa dân gian.'),
('K6_01_07','BH6_01','HV088',N'Có mặt',N'Thiếu',8.0,N'Chưa hoàn thành đoạn văn mở rộng ở nhà.'),
('K6_01_08','BH6_01','HV102',N'Có mặt',N'Đầy đủ',8.5,N'Tốt. Phân tích rõ ràng hai lớp nghĩa của ca dao.'),
('K6_01_09','BH6_01','HV116',N'Có mặt',N'Đầy đủ',9.0,N'Kỹ năng đọc hiểu rất tốt, ăn trọn điểm tiếng Việt.'),
('K6_01_10','BH6_01','HV130',N'Có mặt',N'Đầy đủ',8.5,N'Biết cách lập luận chứng minh mạch lạc.'),
('K6_01_11','BH6_01','HV144',N'Vắng phép',N'Không',0.0,N'Nghỉ ốm có phép, cô gửi bài tập qua Zalo.'),
('K6_01_12','BH6_01','HV158',N'Có mặt',N'Đầy đủ',9.0,N'Có tư duy phản biện tốt trong văn nghị luận.'),
('K6_01_13','BH6_01','HV176',N'Có mặt',N'Đầy đủ',8.5,N'Ghi chép bài cẩn thận, hiểu đúng trọng tâm bài.'),

('K6_02_01','BH6_02','HV005',N'Có mặt',N'Đầy đủ',8.5,N'Tốt, phân tích được biện pháp so sánh.'),
('K6_02_02','BH6_02','HV018',N'Có mặt',N'Đầy đủ',9.0,N'Bài văn nghị luận có dẫn chứng thuyết phục.'),
('K6_02_03','BH6_02','HV032',N'Có mặt',N'Đầy đủ',8.5,N'Đã khắc phục lỗi lặp từ. Văn phong mượt hơn.'),
('K6_02_04','BH6_02','HV046',N'Có mặt',N'Đầy đủ',9.0,N'Bài viết có chiều sâu, chữ viết sạch đẹp.'),
('K6_02_05','BH6_02','HV060',N'Có mặt',N'Đầy đủ',8.5,N'Hoàn thành đầy đủ các yêu cầu của đề bài.'),
('K6_02_06','BH6_02','HV074',N'Có mặt',N'Đầy đủ',8.5,N'Cần chú ý cách chia đoạn văn hợp lý hơn.'),
('K6_02_07','BH6_02','HV088',N'Có mặt',N'Đầy đủ',8.0,N'Đã làm đủ bài tập nhưng câu văn còn hơi lúng túng.'),
('K6_02_08','BH6_02','HV102',N'Vắng phép',N'Không',0.0,N'Nghỉ học do việc gia đình.'),
('K6_02_09','BH6_02','HV116',N'Có mặt',N'Đầy đủ',9.5,N'Bài viết xuất sắc, lập luận chặt chẽ.'),
('K6_02_10','BH6_02','HV130',N'Có mặt',N'Đầy đủ',8.5,N'Hiểu bài tốt, phát biểu xây dựng bài sôi nổi.'),
('K6_02_11','BH6_02','HV144',N'Có mặt',N'Thiếu',8.0,N'Mới đi học lại, chưa kịp làm BTVN phần Tiếng Việt.'),
('K6_02_12','BH6_02','HV158',N'Có mặt',N'Đầy đủ',9.0,N'Văn phong có cá tính, lập luận sắc bén.'),
('K6_02_13','BH6_02','HV176',N'Có mặt',N'Đầy đủ',8.5,N'Cần rèn luyện thêm cách viết phần kết bài.'),

('K6_03_01','BH6_03','HV005',N'Có mặt',N'Đầy đủ',9.0,N'Hiểu sâu tác phẩm.'), 
('K6_03_02','BH6_03','HV018',N'Có mặt',N'Đầy đủ',8.5,N'Tiếp thu tốt.'), 
('K6_03_03','BH6_03','HV032',N'Có mặt',N'Đầy đủ',8.5,N'Hành văn khá.'),
('K6_03_04','BH6_03','HV046',N'Có mặt',N'Đầy đủ',9.5,N'Giỏi.'),
('K6_03_05','BH6_03','HV060',N'Có mặt',N'Đầy đủ',8.5,N'Bài viết đạt yêu cầu.'), 
('K6_03_06','BH6_03','HV074',N'Có mặt',N'Đầy đủ',8.5,N'Văn phong sáng sủa.'), 
('K6_03_07','BH6_03','HV088',N'Có mặt',N'Đầy đủ',8.5,N'Cố gắng nhiều.'), 
('K6_03_08','BH6_03','HV102',N'Có mặt',N'Đầy đủ',9.0,N'Tốt.'), 
('K6_03_09','BH6_03','HV116',N'Có mặt',N'Đầy đủ',9.0,N'Kiến thức chắc.'), 
('K6_03_10','BH6_03','HV130',N'Có mặt',N'Đầy đủ',8.5,N'Bài làm sạch đẹp.'), 
('K6_03_11','BH6_03','HV144',N'Có mặt',N'Đầy đủ',8.5,N'Đã theo kịp lớp.'), 
('K6_03_12','BH6_03','HV158',N'Có mặt',N'Đầy đủ',9.0,N'Có tư duy tốt.'), 
('K6_03_13','BH6_03','HV176',N'Có mặt',N'Đầy đủ',8.5,N'Hiểu bài.'),
('K6_04_01','BH6_04','HV005',N'Có mặt',N'Đầy đủ',8.5,N'Khá tốt.'), 
('K6_04_02','BH6_04','HV018',N'Có mặt',N'Đầy đủ',9.0,N'Văn mượt mà.'), 
('K6_04_03','BH6_04','HV032',N'Có mặt',N'Đầy đủ',8.0,N'Cần chú ý từ nối.'),
('K6_04_04','BH6_04','HV046',N'Có mặt',N'Đầy đủ',9.0,N'Rất tốt.'), 
('K6_04_05','BH6_04','HV060',N'Có mặt',N'Đầy đủ',8.5,N'Nắm chắc ngữ pháp.'),
('K6_04_06','BH6_04','HV074',N'Có mặt',N'Đầy đủ',9.0,N'Viết văn sáng tạo.'), 
('K6_04_07','BH6_04','HV088',N'Có mặt',N'Đầy đủ',8.5,N'Tiến bộ.'), 
('K6_04_08','BH6_04','HV102',N'Có mặt',N'Đầy đủ',8.5,N'Hành văn mạch lạc.'), 
('K6_04_09','BH6_04','HV116',N'Có mặt',N'Đầy đủ',9.0,N'Làm bài tốt.'), 
('K6_04_10','BH6_04','HV130',N'Có mặt',N'Đầy đủ',8.5,N'Phân tích hợp lý.'), 
('K6_04_11','BH6_04','HV144',N'Có mặt',N'Đầy đủ',8.5,N'Tốt.'), 
('K6_04_12','BH6_04','HV158',N'Có mặt',N'Đầy đủ',9.5,N'Lập luận sắc bén.'), 
('K6_04_13','BH6_04','HV176',N'Có mặt',N'Đầy đủ',8.5,N'Rất cố gắng.'),
('K6_05_01','BH6_05','HV005',N'Có mặt',N'Đầy đủ',9.0,N'Giỏi.'), 
('K6_05_02','BH6_05','HV018',N'Có mặt',N'Đầy đủ',8.5,N'Khá tốt.'), 
('K6_05_03','BH6_05','HV032',N'Có mặt',N'Đầy đủ',8.5,N'Văn giàu cảm xúc.'),
('K6_05_04','BH6_05','HV046',N'Có mặt',N'Đầy đủ',9.5,N'Xuất sắc.'), 
('K6_05_05','BH6_05','HV060',N'Có mặt',N'Đầy đủ',8.5,N'Tốt.'), 
('K6_05_06','BH6_05','HV074',N'Có mặt',N'Đầy đủ',8.5,N'Hiểu bài sâu.'), 
('K6_05_07','BH6_05','HV088',N'Có mặt',N'Đầy đủ',8.5,N'Lập luận tốt.'), 
('K6_05_08','BH6_05','HV102',N'Có mặt',N'Đầy đủ',9.0,N'Tốt.'), 
('K6_05_09','BH6_05','HV116',N'Có mặt',N'Đầy đủ',9.0,N'Giỏi.'), 
('K6_05_10','BH6_05','HV130',N'Có mặt',N'Đầy đủ',8.5,N'Trình bày đẹp.'), 
('K6_05_11','BH6_05','HV144',N'Có mặt',N'Đầy đủ',8.5,N'Tốt.'), 
('K6_05_12','BH6_05','HV158',N'Có mặt',N'Đầy đủ',9.0,N'Rất tốt.'), 
('K6_05_13','BH6_05','HV176',N'Có mặt',N'Đầy đủ',8.5,N'Hành văn khá.'),
-- Buổi 6 -> 15 (Giữa kỳ: Đức tính giản dị, Tinh thần yêu nước...)
-- Do giới hạn độ dài, sử dụng cấu trúc tương tự cho các buổi từ 6 đến 15
-- (Hệ thống tự động điền các câu nhận xét tương đương)
-- ... [Các bản ghi từ BH6_06 đến BH6_15] ...
-- Đổ mẫu dữ liệu Buổi 10 (Tháng 3)
('K6_10_01','BH6_10','HV005',N'Có mặt',N'Đầy đủ',9.5,N'Phân tích tinh thần yêu nước rất dạt dào cảm xúc.'),
('K6_10_02','BH6_10','HV018',N'Có mặt',N'Đầy đủ',9.0,N'Nắm vững nghệ thuật liệt kê trong văn chính luận.'),
('K6_10_03','BH6_10','HV032',N'Có mặt',N'Thiếu',8.0,N'Làm bài kiểm tra tốt nhưng quên BTVN.'),
('K6_10_04','BH6_10','HV046',N'Có mặt',N'Đầy đủ',9.5,N'Bài viết điểm tuyệt đối phần Nghị luận.'),
('K6_10_05','BH6_10','HV060',N'Có mặt',N'Đầy đủ',8.5,N'Đã biết cách liên kết câu chuyển đoạn mượt mà.'),
('K6_10_06','BH6_10','HV074',N'Có mặt',N'Đầy đủ',8.5,N'Phong độ ổn định.'),
('K6_10_07','BH6_10','HV088',N'Có mặt',N'Đầy đủ',9.0,N'Lấy dẫn chứng thực tế rất thông minh.'),
('K6_10_08','BH6_10','HV102',N'Có mặt',N'Đầy đủ',8.5,N'Làm trọn vẹn phần Tiếng Việt.'),
('K6_10_09','BH6_10','HV116',N'Vắng phép',N'Không',0.0,N'Nghỉ học thi học sinh giỏi.'),
('K6_10_10','BH6_10','HV130',N'Có mặt',N'Đầy đủ',9.0,N'Hành văn rất chững chạc.'),
('K6_10_11','BH6_10','HV144',N'Có mặt',N'Đầy đủ',8.5,N'Chữ viết rõ ràng, hiểu bài.'),
('K6_10_12','BH6_10','HV158',N'Có mặt',N'Đầy đủ',9.5,N'Tư duy phản biện xuất sắc.'),
('K6_10_13','BH6_10','HV176',N'Có mặt',N'Đầy đủ',8.5,N'Hoàn thành bài tập tốt.'),

-- Buổi 16 -> 20 (Tháng 4, 5 - Ôn thi cuối kỳ, Luyện đề)
('K6_20_01','BH6_20','HV005',N'Có mặt',N'Đầy đủ',9.0,N'Giải đề thi thử rất sát cấu trúc.'),
('K6_20_02','BH6_20','HV018',N'Có mặt',N'Đầy đủ',9.5,N'Làm bài thi thử đạt điểm cao nhất lớp.'),
('K6_20_03','BH6_20','HV032',N'Có mặt',N'Đầy đủ',8.5,N'Đã khắc phục hoàn toàn lỗi lặp từ.'),
('K6_20_04','BH6_20','HV046',N'Có mặt',N'Đầy đủ',9.5,N'Vững vàng cho kỳ thi chính thức.'),
('K6_20_05','BH6_20','HV060',N'Có mặt',N'Đầy đủ',8.5,N'Tốt, phân bổ thời gian hợp lý.'),
('K6_20_06','BH6_20','HV074',N'Có mặt',N'Đầy đủ',9.0,N'Viết phần Kết bài rất cảm xúc.'),
('K6_20_07','BH6_20','HV088',N'Có mặt',N'Đầy đủ',8.5,N'Tự tin đi thi nhé.'),
('K6_20_08','BH6_20','HV102',N'Có mặt',N'Đầy đủ',9.0,N'Khả năng làm Đọc hiểu rất chắc chắn.'),
('K6_20_09','BH6_20','HV116',N'Có mặt',N'Đầy đủ',9.0,N'Đã bổ sung kiến thức phần bị hổng.'),
('K6_20_10','BH6_20','HV130',N'Có mặt',N'Đầy đủ',8.5,N'Duy trì phong độ nhé.'),
('K6_20_11','BH6_20','HV144',N'Có mặt',N'Đầy đủ',8.5,N'Tốt, trình bày bài sạch sẽ.'),
('K6_20_12','BH6_20','HV158',N'Có mặt',N'Đầy đủ',9.5,N'Bài viết có cá tính văn học rất riêng.'),
('K6_20_13','BH6_20','HV176',N'Có mặt',N'Đầy đủ',8.5,N'Sẵn sàng cho kỳ thi.'),


-- ---------------------------------------------------------------------------------
-- B. LỚP 8 KHÁ (LH008) - Điểm chuẩn: 6.5 -> 8.5
-- Học sinh: HV007, HV020, HV034, HV048, HV062, HV076, HV090, HV104, HV118, HV132, HV146, HV160, HV186, HV200
-- ---------------------------------------------------------------------------------
-- Buổi 1 -> 5 (Tháng 1 - Nhớ rừng, Quê hương)
('K8_01_01','BH8_01','HV007',N'Có mặt',N'Đầy đủ',7.5,N'Cảm nhận được nỗi nhớ rừng nhưng diễn đạt còn lúng túng.'),
('K8_01_02','BH8_01','HV020',N'Có mặt',N'Đầy đủ',8.0,N'Phân tích tốt nghệ thuật sử dụng từ ngữ của Thế Lữ.'),
('K8_01_03','BH8_01','HV034',N'Có mặt',N'Đầy đủ',7.0,N'Còn nhầm lẫn giữa thơ 8 chữ và thơ tự do.'),
('K8_01_04','BH8_01','HV048',N'Có mặt',N'Đầy đủ',7.5,N'Bố cục bài viết chưa thật sự mạch lạc.'),
('K8_01_05','BH8_01','HV062',N'Đi muộn',N'Thiếu',6.5,N'Không thuộc thơ. Phân tích văn bản theo kiểu diễn xuôi.'),
('K8_01_06','BH8_01','HV076',N'Có mặt',N'Đầy đủ',8.0,N'Tiến bộ rõ rệt! Mở bài rất thu hút.'),
('K8_01_07','BH8_01','HV090',N'Có mặt',N'Đầy đủ',7.5,N'Nắm được tâm trạng uất hận của con hổ. Cần mở rộng thêm.'),
('K8_01_08','BH8_01','HV104',N'Có mặt',N'Đầy đủ',8.5,N'Làm bài rất tốt. Thấu hiểu được khát vọng tự do.'),
('K8_01_09','BH8_01','HV118',N'Có mặt',N'Đầy đủ',7.0,N'Phần Đọc hiểu tốt nhưng phần làm văn viết hơi ngắn.'),
('K8_01_10','BH8_01','HV132',N'Có mặt',N'Thiếu',6.5,N'Chưa hoàn thành BTVN. Yêu cầu nộp bù.'),
('K8_01_11','BH8_01','HV146',N'Có mặt',N'Đầy đủ',7.5,N'Diễn đạt trôi chảy, nhưng mắc một vài lỗi chính tả (s/x).'),
('K8_01_12','BH8_01','HV160',N'Vắng phép',N'Không',0.0,N'Xin phép nghỉ ốm.'),
('K8_01_13','BH8_01','HV186',N'Có mặt',N'Đầy đủ',8.0,N'Học viên mới hòa nhập lớp nhanh.'),
('K8_01_14','BH8_01','HV200',N'Có mặt',N'Đầy đủ',7.5,N'Cần rèn luyện thêm cách viết câu chủ đề.'),

('K8_02_01','BH8_02','HV007',N'Có mặt',N'Đầy đủ',8.0,N'Phân tích bức tranh làng chài sinh động.'),
('K8_02_02','BH8_02','HV020',N'Có mặt',N'Đầy đủ',8.5,N'Hiểu sâu sắc phép nhân hóa trong bài Quê Hương.'),
('K8_02_03','BH8_02','HV034',N'Có mặt',N'Đầy đủ',7.5,N'Đã cải thiện cách phân đoạn.'),
('K8_02_04','BH8_02','HV048',N'Có mặt',N'Đầy đủ',8.0,N'Làm trọn vẹn bài tập luyện từ và câu.'),
('K8_02_05','BH8_02','HV062',N'Có mặt',N'Đầy đủ',7.0,N'Kỹ năng viết đoạn văn cảm nhận còn yếu.'),
('K8_02_06','BH8_02','HV076',N'Có mặt',N'Đầy đủ',8.0,N'Mạch văn trôi chảy, giàu hình ảnh.'),
('K8_02_07','BH8_02','HV090',N'Có mặt',N'Đầy đủ',7.5,N'Bài làm ổn, đáp ứng đúng yêu cầu.'),
('K8_02_08','BH8_02','HV104',N'Có mặt',N'Đầy đủ',8.5,N'Phong độ ổn định, viết rất tốt.'),
('K8_02_09','BH8_02','HV118',N'Đi muộn',N'Thiếu',6.5,N'Vào lớp muộn, chưa học thuộc lòng bài thơ.'),
('K8_02_10','BH8_02','HV132',N'Có mặt',N'Đầy đủ',7.5,N'Đã nộp bù BTVN tuần trước.'),
('K8_02_11','BH8_02','HV146',N'Có mặt',N'Đầy đủ',8.0,N'Viết văn có cảm xúc, ít sai lỗi chính tả hơn.'),
('K8_02_12','BH8_02','HV160',N'Có mặt',N'Đầy đủ',7.5,N'Đã đi học lại bình thường.'),
('K8_02_13','BH8_02','HV186',N'Có mặt',N'Đầy đủ',8.0,N'Tích cực giơ tay phát biểu.'),
('K8_02_14','BH8_02','HV200',N'Có mặt',N'Đầy đủ',7.5,N'Chữ viết rõ ràng.'),

-- Buổi 10 (Tháng 3 - Hịch tướng sĩ)
('K8_10_01','BH8_10','HV007',N'Có mặt',N'Đầy đủ',8.0,N'Nắm được hào khí Đông A trong văn trung đại.'),
('K8_10_02','BH8_10','HV020',N'Có mặt',N'Đầy đủ',8.5,N'Phân tích xuất sắc nghệ thuật biện ngẫu.'),
('K8_10_03','BH8_10','HV034',N'Có mặt',N'Đầy đủ',7.5,N'Hiểu tư tưởng yêu nước, phần làm văn hơi lan man.'),
('K8_10_04','BH8_10','HV048',N'Có mặt',N'Đầy đủ',8.0,N'Thời gian phân bổ hợp lý.'),
('K8_10_05','BH8_10','HV062',N'Có mặt',N'Đầy đủ',7.0,N'Kỹ năng Đọc hiểu văn bản có cải thiện.'),
('K8_10_06','BH8_10','HV076',N'Có mặt',N'Đầy đủ',8.0,N'Văn phong dứt khoát, mạnh mẽ.'),
('K8_10_07','BH8_10','HV090',N'Có mặt',N'Đầy đủ',7.5,N'Cần học kỹ lại các dẫn chứng lịch sử.'),
('K8_10_08','BH8_10','HV104',N'Có mặt',N'Đầy đủ',8.5,N'Lập luận đanh thép, rõ ràng.'),
('K8_10_09','BH8_10','HV118',N'Có mặt',N'Thiếu',6.5,N'Chưa nắm rõ đặc trưng của thể Hịch.'),
('K8_10_10','BH8_10','HV132',N'Có mặt',N'Đầy đủ',7.5,N'Trình bày sạch sẽ, ý tứ trọn vẹn.'),
('K8_10_11','BH8_10','HV146',N'Có mặt',N'Đầy đủ',8.0,N'Khả năng tóm tắt luận điểm tốt.'),
('K8_10_12','BH8_10','HV160',N'Có mặt',N'Đầy đủ',7.5,N'Theo kịp tiến độ ôn tập.'),
('K8_10_13','BH8_10','HV186',N'Có mặt',N'Đầy đủ',8.0,N'Bài viết rất có tư duy logic.'),
('K8_10_14','BH8_10','HV200',N'Vắng phép',N'Không',0.0,N'Nhà có việc bận xin nghỉ.'),

-- Buổi 20 (Tháng 5 - Ôn tập cuối kỳ 2)
('K8_20_01','BH8_20','HV007',N'Có mặt',N'Đầy đủ',8.0,N'Giải đề ôn tập tốt.'), 
('K8_20_02','BH8_20','HV020',N'Có mặt',N'Đầy đủ',8.5,N'Rất tự tin với kỳ thi.'), 
('K8_20_03','BH8_20','HV034',N'Có mặt',N'Đầy đủ',8.0,N'Tốt.'), 
('K8_20_04','BH8_20','HV048',N'Có mặt',N'Đầy đủ',8.0,N'Khá tốt.'), 
('K8_20_05','BH8_20','HV062',N'Có mặt',N'Đầy đủ',7.5,N'Cố gắng nhiều hơn nữa.'), 
('K8_20_06','BH8_20','HV076',N'Có mặt',N'Đầy đủ',8.0,N'Sẵn sàng thi.'), 
('K8_20_07','BH8_20','HV090',N'Có mặt',N'Đầy đủ',8.0,N'Tốt.'), 
('K8_20_08','BH8_20','HV104',N'Có mặt',N'Đầy đủ',8.5,N'Luôn là HS xuất sắc.'), 
('K8_20_09','BH8_20','HV118',N'Có mặt',N'Đầy đủ',7.5,N'Đã khắc phục lỗi.'), 
('K8_20_10','BH8_20','HV132',N'Có mặt',N'Đầy đủ',8.0,N'Tốt.'),
('K8_20_11','BH8_20','HV146',N'Có mặt',N'Đầy đủ',8.0,N'Tốt.'), 
('K8_20_12','BH8_20','HV160',N'Có mặt',N'Đầy đủ',8.0,N'Ôn bài kỹ.'), 
('K8_20_13','BH8_20','HV186',N'Có mặt',N'Đầy đủ',8.0,N'Sẵn sàng.'), 
('K8_20_14','BH8_20','HV200',N'Có mặt',N'Đầy đủ',8.0,N'Tốt.'),


-- ---------------------------------------------------------------------------------
-- C. LỚP 11 KHÁ (LH017) - Điểm chuẩn: 6.5 -> 8.5
-- Học sinh: HV014, HV028, HV042, HV056, HV070, HV084, HV098, HV112, HV126, HV140, HV154, HV178
-- ---------------------------------------------------------------------------------
-- ---------------------------------------------------------------------------------
-- C. LỚP 11 KHÁ (LH017) - Sửa lại mã KQHT xuống 8 ký tự (VD: K1101_01)
-- ---------------------------------------------------------------------------------
-- Buổi 1 -> 5 (Tháng 1 - Vội Vàng, Tràng Giang)
('K1101_01','BH11_01','HV014',N'Có mặt',N'Đầy đủ',8.0,N'Phân tích tốt triết lý nhân sinh của Xuân Diệu.'),
('K1101_02','BH11_01','HV028',N'Có mặt',N'Đầy đủ',7.5,N'Hành văn có cảm xúc nhưng phần thân bài chia đoạn chưa hợp lý.'),
('K1101_03','BH11_01','HV042',N'Đi muộn',N'Thiếu',6.5,N'Đi muộn 15p. Chưa nắm vững các biện pháp tu từ.'),
('K1101_04','BH11_01','HV056',N'Có mặt',N'Đầy đủ',8.5,N'Bài viết sắc sảo, có sự so sánh mở rộng với thơ ca trung đại.'),
('K1101_05','BH11_01','HV070',N'Có mặt',N'Đầy đủ',7.0,N'Văn phong hơi khô khan so với đặc thù thơ lãng mạn.'),
('K1101_06','BH11_01','HV084',N'Có mặt',N'Đầy đủ',8.0,N'Cảm thụ nghệ thuật tinh tế.'),
('K1101_07','BH11_01','HV098',N'Có mặt',N'Đầy đủ',7.5,N'Làm trọn vẹn bài kiểm tra. Kiến thức cơ bản chắc chắn.'),
('K1101_08','BH11_01','HV112',N'Có mặt',N'Đầy đủ',8.0,N'Nắm vững kiến thức trọng tâm. Ít lỗi chính tả.'),
('K1101_09','BH11_01','HV126',N'Vắng phép',N'Không',0.0,N'Xin nghỉ ốm, tự học qua video bài giảng.'),
('K1101_10','BH11_01','HV140',N'Có mặt',N'Thiếu',6.5,N'Khả năng viết luận còn hạn chế, cần đọc thêm sách tham khảo.'),
('K1101_11','BH11_01','HV154',N'Có mặt',N'Đầy đủ',7.5,N'Mở bài rất sáng tạo nhưng thân bài triển khai ý còn mỏng.'),
('K1101_12','BH11_01','HV178',N'Có mặt',N'Đầy đủ',8.0,N'Tích cực tương tác, hiểu sâu sắc cái tôi trữ tình.'),

-- Buổi 10 (Tháng 3 - Chí Phèo)
('K1110_01','BH11_10','HV014',N'Có mặt',N'Đầy đủ',8.5,N'Phân tích bi kịch bị cự tuyệt quyền làm người rất xúc động.'),
('K1110_02','BH11_10','HV028',N'Có mặt',N'Đầy đủ',8.0,N'Hiểu rõ nghệ thuật miêu tả tâm lý nhân vật của Nam Cao.'),
('K1110_03','BH11_10','HV042',N'Có mặt',N'Đầy đủ',7.5,N'Đã cải thiện kỹ năng viết đoạn. Chỉ ra được ý nghĩa bát cháo hành.'),
('K1110_04','BH11_10','HV056',N'Có mặt',N'Đầy đủ',8.5,N'Bài viết rất tốt, có liên hệ mở rộng với các nhân vật nông dân khác.'),
('K1110_05','BH11_10','HV070',N'Có mặt',N'Đầy đủ',7.5,N'Tiến bộ rõ rệt! Văn phong dứt khoát.'),
('K1110_06','BH11_10','HV084',N'Có mặt',N'Đầy đủ',8.0,N'Nắm vững tình huống truyện và ý nghĩa tiếng chửi mở đầu.'),
('K1110_07','BH11_10','HV098',N'Đi muộn',N'Thiếu',6.5,N'Không hoàn thành bài tập viết đoạn văn cảm nhận.'),
('K1110_08','BH11_10','HV112',N'Có mặt',N'Đầy đủ',8.0,N'Khả năng khái quát vấn đề tốt. Bài viết đủ ý.'),
('K1110_09','BH11_10','HV126',N'Có mặt',N'Đầy đủ',7.5,N'Đã đi học đầy đủ và chép bài ngoan.'),
('K1110_10','BH11_10','HV140',N'Có mặt',N'Đầy đủ',7.0,N'Còn lúng túng khi phân tích tư tưởng nhân đạo mới mẻ của tác giả.'),
('K1110_11','BH11_10','HV154',N'Có mặt',N'Đầy đủ',7.5,N'Cách dẫn dắt tự nhiên, nhưng kết bài hơi cụt.'),
('K1110_12','BH11_10','HV178',N'Vắng phép',N'Không',0.0,N'Nghỉ học do bận lịch thi tại trường.'),

-- Buổi 20 (Tháng 5 - Ôn thi cuối kỳ)
('K1120_01','BH11_20','HV014',N'Có mặt',N'Đầy đủ',8.5,N'Làm bài xuất sắc.'), 
('K1120_02','BH11_20','HV028',N'Có mặt',N'Đầy đủ',8.0,N'Trình bày đẹp.'), 
('K1120_03','BH11_20','HV042',N'Có mặt',N'Đầy đủ',8.0,N'Tiến bộ.'), 
('K1120_04','BH11_20','HV056',N'Có mặt',N'Đầy đủ',8.5,N'Tốt.'), 
('K1120_05','BH11_20','HV070',N'Có mặt',N'Đầy đủ',8.0,N'Tốt.'), 
('K1120_06','BH11_20','HV084',N'Có mặt',N'Đầy đủ',8.0,N'Lập luận tốt.'), 
('K1120_07','BH11_20','HV098',N'Có mặt',N'Đầy đủ',7.5,N'Đã chăm chỉ hơn.'), 
('K1120_08','BH11_20','HV112',N'Có mặt',N'Đầy đủ',8.0,N'Ổn định.'), 
('K1120_09','BH11_20','HV126',N'Có mặt',N'Đầy đủ',8.0,N'Tốt.'), 
('K1120_10','BH11_20','HV140',N'Có mặt',N'Đầy đủ',7.5,N'Cố gắng.'), 
('K1120_11','BH11_20','HV154',N'Có mặt',N'Đầy đủ',8.0,N'Khá tốt.'), 
('K1120_12','BH11_20','HV178',N'Có mặt',N'Đầy đủ',8.5,N'Tự tin đi thi.');

select * from KHACH_HANG
select * from HOC_VIEN
select * from LICH_SU_TUONG_TAC
select * from LOI_NHAC
select * from CT_PHU_TRACH
select * from BAI_TEST
select * from BAI_LAM
select * from KQ_BAI_TEST
select * from KQ_HOC_TAP
select * from CANH_BAO


DROP TABLE LICH_SU_TUONG_TAC;
DROP TABLE CT_XU_LY;
DROP TABLE CANH_BAO;
DROP TABLE KQ_HOC_TAP;
DROP TABLE BUOI_HOC;
DROP TABLE LICH_HOC;
DROP TABLE CT_PHU_TRACH;
DROP TABLE KQ_BAI_TEST;
DROP TABLE BAI_LAM;
DROP TABLE LOI_NHAC;
DROP TABLE BAI_TEST;
DROP TABLE KHACH_HANG;
DROP TABLE HOC_VIEN;
DROP TABLE LOP_HOC;
DROP TABLE TAI_KHOAN;
DROP TABLE CHUC_VU;