-- 1. Bảng Tài khoản
CREATE TABLE TaiKhoan (
    Username VARCHAR(50) PRIMARY KEY,
    Password VARCHAR(50) NOT NULL,
    HoTen NVARCHAR(100)
);

-- 2. Bảng Sản phẩm trà sữa
CREATE TABLE SanPham (
    MaSP INT IDENTITY(1,1) PRIMARY KEY,
    TenSP NVARCHAR(100) NOT NULL,
    GiaTien DECIMAL(18,0) NOT NULL,
    MoTa NVARCHAR(MAX),
    HinhAnh VARCHAR(255)
);

-- 3. Bảng Hóa đơn
CREATE TABLE HoaDon (
    MaHD INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(50) FOREIGN KEY REFERENCES TaiKhoan(Username),
    NgayLap DATETIME DEFAULT GETDATE(),
    TongTien DECIMAL(18,0) NOT NULL
);

-- 4. Bảng Chi tiết hóa đơn
CREATE TABLE ChiTietHoaDon (
    MaHD INT FOREIGN KEY REFERENCES HoaDon(MaHD),
    MaSP INT FOREIGN KEY REFERENCES SanPham(MaSP),
    SoLuong INT NOT NULL,
    DonGia DECIMAL(18,0) NOT NULL,
    PRIMARY KEY (MaHD, MaSP)
);

-- Thêm tài khoản đăng nhập mẫu
INSERT INTO TaiKhoan VALUES ('admin', '123', N'Quản trị viên'), ('svtest', '123', N'Khách hàng Test');

-- Thêm 8 sản phẩm trà sữa kèm hình ảnh
INSERT INTO SanPham (TenSP, GiaTien, MoTa, HinhAnh) VALUES 
(N'Trà Sữa Trân Châu Đường Đen', 35000, N'Sự hòa quyện hoàn hảo giữa sữa tươi thanh trùng béo ngậy và trân châu nấu đường đen Hàn Quốc dẻo thơm, ấm nóng.', N'https://images.unsplash.com/photo-1558857563-b371033873b8?w=600&q=80'),
(N'Trà Đào Cam Sả Nhiệt Đới', 32000, N'Trà đen ủ lạnh thanh mát kết hợp cùng những miếng đào ngâm giòn rụm, cam vàng tươi và hương sả tự nhiên dịu nhẹ.', N'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=600&q=80'),
(N'Trà Sữa Matcha Đậu Đỏ', 42000, N'Bột trà xanh Matcha Uji Nhật Bản đậm vị chát nhẹ, cân bằng hoàn hảo với lớp đậu đỏ hầm mềm ngọt bùi.', N'https://images.unsplash.com/photo-1515823064-d6e0c04616a7?w=600&q=80'),
(N'Hồng Trà Kem Cheese Macchiato', 38000, N'Hồng trà nguyên lá đậm đà phủ bên trên là lớp kem phô mai mặn béo mịn màng, thơm lừng.', N'https://images.unsplash.com/photo-1544787219-7f47ccb76574?w=600&q=80'),
(N'Trà Sữa Khoai Môn Nghiền', 40000, N'Khoai môn tươi hấp chín nghiền mịn dẻo bùi hòa cùng cốt trà sữa ô long thơm ngát, sắc tím bắt mắt.', N'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=600&q=80'),
(N'Trà Vải Hoa Hồng', 35000, N'Hương thơm quyến rũ từ cánh hoa hồng sấy khô kết hợp vị ngọt thanh của trái vải thiều tươi mọng nước.', N'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=600&q=80'),
(N'Trà Sữa Socola Kem Trứng Nướng', 45000, N'Vị cacao nguyên chất đắng nhẹ quyện cùng lớp kem trứng khò lửa caramel thơm lừng béo ngậy.', N'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=600&q=80'),
(N'Trà Ô Long Sen Vàng', 39000, N'Trà Ô Long rang mộc thanh khiết kết hợp hạt sen bùi bùi và lớp kem sữa mặn đặc trưng.', N'https://images.unsplash.com/photo-1576092768241-dec231879fc3?w=600&q=80');