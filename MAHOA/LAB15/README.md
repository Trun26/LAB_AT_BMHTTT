# LAB15 – HÀM BĂM, CHỨNG CHỈ SỐ VÀ BCRYPT

## 🔗 Liên kết

- **Video demo YouTube:** https://youtu.be/-0s1TOIjSqI
- **GitHub:** https://github.com/Trun26/LAB_AT_BMHTTT.git
- **Thư mục bài thực hành:** https://github.com/Trun26/LAB_AT_BMHTTT/tree/main/MAHOA/LAB15

## 1. Thông tin sinh viên

| Thông tin | Nội dung |
|---|---|
| Họ và tên | Đào Quốc Trung |
| MSSV | 1150080121 |
| Ngành | Tin học môi trường |
| Môn học | An toàn và bảo mật hệ thống thông tin |
| Bài thực hành | LAB15 – Hàm băm |

## 2. Giới thiệu

Bài thực hành xây dựng ứng dụng Java Swing nhằm tìm hiểu và triển khai các thuật toán băm, kiểm tra tính toàn vẹn dữ liệu, tạo chứng chỉ số X.509 tự ký và bảo mật mật khẩu bằng BCrypt.

Ứng dụng được tích hợp với Microsoft SQL Server để lưu trữ lịch sử băm, thông tin chứng chỉ số và tài khoản người dùng.

## 3. Công nghệ sử dụng

- Java JDK 17.
- Apache NetBeans IDE.
- Maven.
- Java Swing.
- Microsoft SQL Server.
- SQL Server Management Studio (SSMS).
- JDBC.
- Bouncy Castle.
- jBCrypt.

## 4. Các chức năng chính

### 4.1. Hàm băm MD5

- Nhập văn bản cần băm.
- Tạo giá trị băm MD5.
- Kết quả có độ dài 128 bit, tương đương 32 ký tự HEX.
- Lưu lịch sử băm vào SQL Server.

### 4.2. Họ hàm băm SHA

Triển khai ba thuật toán:

| Thuật toán | Độ dài bit | Số ký tự HEX |
|---|---:|---:|
| SHA-1 | 160 | 40 |
| SHA-256 | 256 | 64 |
| SHA-512 | 512 | 128 |

Cho phép tạo đồng thời ba giá trị băm từ cùng một văn bản đầu vào.

### 4.3. Kiểm tra tính toàn vẹn tệp

Sử dụng SHA-256 để kiểm tra sự thay đổi của nội dung tệp.

- Choose File: Chọn tệp.
- File Hash: Tính giá trị băm.
- Save Hash: Lưu giá trị băm.
- Verify Hash: Kiểm tra tính toàn vẹn.
- MATCH: Giá trị băm trùng khớp.
- MISMATCH: Giá trị băm không trùng khớp.

### 4.4. Chứng chỉ số X.509

- Tạo chứng chỉ số tự ký.
- Sử dụng khóa RSA 2048 bit.
- Thuật toán chữ ký SHA256withRSA.
- Hiển thị Subject, Issuer, Serial Number và thời hạn chứng chỉ.
- Xuất chứng chỉ dưới định dạng PEM.
- Kiểm tra chứng chỉ bằng công cụ CertUtil trên Windows.

### 4.5. Băm mật khẩu bằng BCrypt

- Băm mật khẩu với cost factor bằng 12.
- Tạo salt ngẫu nhiên khi băm.
- Kiểm tra mật khẩu đúng hoặc sai.
- Kiểm tra mật khẩu tối thiểu 8 ký tự.
- Đăng ký tài khoản vào SQL Server.
- Đăng nhập bằng tài khoản đã đăng ký.
- Không lưu mật khẩu dạng văn bản thuần trong cơ sở dữ liệu.

### 4.6. Kết nối SQL Server

- Kiểm tra kết nối cơ sở dữ liệu.
- Lưu lịch sử thao tác băm.
- Lưu thông tin chứng chỉ số.
- Lưu tài khoản và chuỗi băm BCrypt.
- Hiển thị lịch sử thao tác trên giao diện Java Swing.

## 5. Cấu trúc mã nguồn

```text
LAB5_HamBam/
├── pom.xml
└── src/
    └── main/
        └── java/
            └── week_05/
                ├── BCryptUtil.java
                ├── DbConfig.java
                ├── FileHashUtil.java
                ├── FileTextIO.java
                ├── HashUtil.java
                ├── HistoryDao.java
                ├── MD5Util.java
                ├── SHAUtil.java
                ├── SSLUtil.java
                ├── UserDao.java
                ├── frm_BCrypt.java
                ├── frm_FileHash.java
                ├── frm_KetNoiSQL.java
                ├── frm_LichSu.java
                ├── frm_MD5.java
                ├── frm_Menu.java
                ├── frm_SHA.java
                └── frm_SSL.java
```

Các tệp `.form` của NetBeans được sử dụng để thiết kế giao diện Java Swing.

## 6. Cơ sở dữ liệu

Tên database: `LAB5_HamBam`

| Bảng | Chức năng |
|---|---|
| dbo.HashHistory | Lưu lịch sử băm văn bản và tệp |
| dbo.PasswordUsers | Lưu tài khoản và mật khẩu đã băm BCrypt |
| dbo.CertificateHistory | Lưu thông tin chứng chỉ số |

Thông tin kết nối:

| Thuộc tính | Giá trị |
|---|---|
| Server | 127.0.0.1 |
| Port | 14333 |
| Database | LAB5_HamBam |
| Username | lab5_user |
| Password | Nhập khi chạy chương trình |

## 7. Hướng dẫn cài đặt và chạy chương trình

### Bước 1: Clone repository

```bash
git clone https://github.com/Trun26/LAB_AT_BMHTTT.git
```

### Bước 2: Chuẩn bị cơ sở dữ liệu

- Khởi động SQL Server.
- Mở SQL Server Management Studio.
- Chạy script SQL của bài thực hành để tạo cơ sở dữ liệu.
- Thiết lập tài khoản và quyền truy cập phù hợp.

### Bước 3: Mở project

- Giải nén project `LAB5_HamBam.zip`.
- Mở Apache NetBeans.
- Chọn File → Open Project.
- Chọn thư mục `LAB5_HamBam`.

### Bước 4: Build project

Nhấn tổ hợp phím `Shift + F11` để Clean and Build.

### Bước 5: Chạy chương trình

Nhấn `F6` hoặc chạy trực tiếp file `frm_Menu.java`.

### Bước 6: Kết nối SQL Server

- Chọn Kết nối SQL Server trên menu chính.
- Nhập thông tin kết nối.
- Bấm Test Connection.
- Sau khi kết nối thành công, thực hiện các chức năng của chương trình.

## 8. Kết quả kiểm thử

| STT | Nội dung kiểm thử | Kết quả |
|---:|---|---|
| 1 | Băm văn bản bằng MD5 | PASS |
| 2 | Băm văn bản bằng SHA-1 | PASS |
| 3 | Băm văn bản bằng SHA-256 | PASS |
| 4 | Băm văn bản bằng SHA-512 | PASS |
| 5 | Tính SHA-256 của tệp | PASS |
| 6 | Lưu giá trị băm của tệp | PASS |
| 7 | Kiểm tra tệp không thay đổi – MATCH | PASS |
| 8 | Kiểm tra tệp đã thay đổi – MISMATCH | PASS |
| 9 | Tạo chứng chỉ X.509 tự ký | PASS |
| 10 | Xuất chứng chỉ PEM | PASS |
| 11 | Kiểm tra chứng chỉ bằng CertUtil | PASS |
| 12 | Kiểm tra CN để trống | PASS |
| 13 | Băm mật khẩu bằng BCrypt | PASS |
| 14 | Xác minh mật khẩu đúng | PASS |
| 15 | Xác minh mật khẩu sai | PASS |
| 16 | Kiểm tra mật khẩu dưới 8 ký tự | PASS |
| 17 | Đăng ký tài khoản SQL Server | PASS |
| 18 | Đăng nhập tài khoản SQL Server | PASS |
| 19 | Kết nối SQL Server | PASS |
| 20 | Lưu và hiển thị lịch sử băm | PASS |

## 9. Kết luận

Qua bài thực hành, sinh viên đã triển khai thành công các thuật toán MD5, SHA-1, SHA-256, SHA-512, kiểm tra tính toàn vẹn tệp, tạo chứng chỉ số X.509 và bảo mật mật khẩu bằng BCrypt.

Ứng dụng Java Swing hoạt động kết hợp với SQL Server, hỗ trợ lưu trữ và truy xuất dữ liệu phục vụ quá trình kiểm thử.

MD5 và SHA-1 chỉ được sử dụng nhằm mục đích học tập, không được khuyến nghị cho các ứng dụng yêu cầu khả năng chống va chạm an toàn hiện nay.

Chứng chỉ tự ký được sử dụng trong môi trường thực hành và không thay thế chứng chỉ được cấp bởi tổ chức chứng thực đáng tin cậy trong môi trường triển khai thực tế.

---

**Sinh viên thực hiện:** Đào Quốc Trung

**MSSV:** 1150080121

**LAB15 – An toàn và bảo mật hệ thống thông tin.**
