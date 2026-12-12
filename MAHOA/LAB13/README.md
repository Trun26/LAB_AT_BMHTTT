# LAB 13 – MÃ HÓA KHÓA CÔNG KHAI

## 1. Thông tin sinh viên

| Thông tin | Nội dung |
|---|---|
| Họ và tên | Đào Quốc Trung |
| MSSV | 1150080121 |
| Lớp | 11_ĐH_THMT |
| Môn học | An toàn và bảo mật hệ thống thông tin |
| Bài thực hành | LAB 13 – Mã hóa khóa công khai |

## 2. Liên kết bài thực hành

- GitHub: [LAB_AT_BMHTTT](https://github.com/Trun26/LAB_AT_BMHTTT)
- Video ytb: [YouTube – LAB13](https://youtu.be/CSiCnxtGXyE)

## 3. Giới thiệu

Bài thực hành xây dựng ứng dụng mã hóa khóa công khai
bằng ngôn ngữ Java, sử dụng giao diện Java Swing và
kết nối cơ sở dữ liệu Microsoft SQL Server.

Ứng dụng hỗ trợ mã hóa, giải mã, tạo cặp khóa,
lưu và nạp khóa, ký số, xác minh chữ ký số,
đồng thời ghi nhận lịch sử thao tác vào cơ sở dữ liệu.

## 4. Mục tiêu bài thực hành

- Tìm hiểu nguyên lý mật mã khóa công khai.
- Thực hiện mã hóa và giải mã bằng RSA.
- Tìm hiểu mật mã đường cong Elliptic (ECC).
- Xây dựng hệ mã lai RSA kết hợp AES-GCM.
- Thực hiện ký số và xác minh chữ ký ECDSA.
- Kiểm tra tính toàn vẹn của dữ liệu.
- Kết nối và lưu lịch sử thao tác vào SQL Server.

## 5. Công nghệ sử dụng

| Công nghệ | Mục đích |
|---|---|
| Java 17 | Ngôn ngữ lập trình |
| Java Swing | Xây dựng giao diện |
| Apache NetBeans | Môi trường phát triển |
| Maven | Quản lý thư viện và biên dịch |
| Java Cryptography Architecture | Xử lý mật mã |
| Microsoft SQL Server | Lưu trữ lịch sử |
| JDBC | Kết nối cơ sở dữ liệu |
| GitHub | Quản lý mã nguồn |

## 6. Nội dung thực hành

### 6.1. Bài 3.1 – RSA Console

- Tạo cặp khóa RSA 2048 bit và 3072 bit.
- Sử dụng RSA-OAEP với SHA-256.
- Mã hóa bản rõ thành bản mã Base64.
- Giải mã và kiểm tra dữ liệu khôi phục.

| Kích thước khóa | Giới hạn bản rõ | Độ dài bản mã Base64 |
|---|---:|---:|
| RSA-2048 | 190 byte | 344 ký tự |
| RSA-3072 | 318 byte | 512 ký tự |

Kết quả kiểm thử với thông điệp HELLO RSA:
khôi phục đúng dữ liệu ở cả hai kích thước khóa.

### 6.2. Bài 3.2 – RSA Swing

Xây dựng giao diện mã hóa RSA với các chức năng:

- Lựa chọn kích thước khóa.
- Generate Keys: tạo cặp khóa.
- Encrypt: mã hóa bản rõ.
- Decrypt: giải mã bản mã.
- Hiển thị trạng thái xử lý.
- Ghi nhận lịch sử thao tác.

### 6.3. Bài 3.3 – Mật mã ECC

Sử dụng đường cong Elliptic secp256r1,
kết hợp ECDH, HKDF-SHA256 và AES-GCM.

Các chức năng:

- Tạo khóa công khai và khóa riêng.
- Lưu và nạp cặp khóa từ tệp.
- Mã hóa và giải mã thông điệp.
- Phát hiện trường hợp sử dụng sai khóa.
- Kiểm tra tính toàn vẹn của bản mã.

### 6.4. Bài 3.4 – Hệ mã lai RSA + AES-GCM

Kết hợp ưu điểm của mật mã bất đối xứng
và mật mã đối xứng.

- AES-GCM thực hiện mã hóa nội dung.
- RSA bảo vệ khóa AES.
- Hỗ trợ mã hóa văn bản dài.
- Hỗ trợ lưu và nạp cặp khóa.
- Kiểm tra bản mã bị thay đổi.
- Từ chối giải mã khi xác thực thất bại.

### 6.5. Bài 3.5 – Chữ ký số ECDSA

Sử dụng thuật toán SHA256withECDSA.

- Tạo cặp khóa ECC.
- Ký thông điệp bằng khóa riêng.
- Xác minh chữ ký bằng khóa công khai.
- Hiển thị VALID khi chữ ký hợp lệ.
- Hiển thị INVALID khi thông điệp bị thay đổi
  hoặc chữ ký không hợp lệ.

## 7. Cấu trúc mã nguồn

```text
LAB3_MaHoaKhoaCongKhai/
├── pom.xml
└── src/
    └── main/
        └── java/
            └── week_03/
                ├── CryptoSupport.java
                ├── FileTextIO.java
                ├── DbConfig.java
                ├── HistoryDao.java
                ├── RSACipher.java
                ├── RSADemo.java
                ├── ECCCipher.java
                ├── RSA_AES_Cipher.java
                ├── ECCSignature.java
                ├── frm_RSA.java
                ├── frm_ECC.java
                ├── frm_RSA_AES.java
                ├── frm_ECC_Signature.java
                ├── frm_KetNoiSQL.java
                ├── frm_LichSu.java
                └── frm_Menu.java
```

Các tệp .form đi kèm được sử dụng để thiết kế
giao diện Java Swing trong NetBeans.

## 8. Cơ sở dữ liệu SQL Server

Tên cơ sở dữ liệu: `LAB3_MaHoaKhoaCongKhai`

Tên bảng: `dbo.History`

| Trường | Kiểu dữ liệu | Ý nghĩa |
|---|---|---|
| Id | BIGINT | Mã lịch sử |
| Algorithm | NVARCHAR(30) | Thuật toán |
| Operation | NVARCHAR(12) | Thao tác |
| InputLength | INT | Độ dài dữ liệu đầu vào |
| Success | BIT | Kết quả thực hiện |
| CreatedAt | DATETIME2(0) | Thời gian thực hiện |

Các thao tác được ghi nhận:

- ENCRYPT: Mã hóa.
- DECRYPT: Giải mã.
- SIGN: Ký số.
- VERIFY: Xác minh chữ ký.

Hệ thống chỉ lưu thông tin lịch sử thao tác,
không lưu bản rõ, bản mã hoặc khóa riêng.

## 9. Hướng dẫn cài đặt và chạy chương trình

### Bước 1: Tải mã nguồn

```bash
git clone https://github.com/Trun26/LAB_AT_BMHTTT.git
```

Truy cập thư mục MAHOA/LAB13 và giải nén project Java.

### Bước 2: Chuẩn bị môi trường

- Cài đặt JDK 17.
- Cài đặt Apache NetBeans.
- Cài đặt Microsoft SQL Server.
- Cài đặt SQL Server Management Studio.

### Bước 3: Khởi tạo cơ sở dữ liệu

- Mở SQL Server Management Studio.
- Kết nối SQL Server bằng tài khoản quản trị.
- Mở và thực thi tệp LAB3_Database.sql.
- Tạo login lab3_user nếu chưa tồn tại.
- Cấu hình quyền SELECT và INSERT trên dbo.History.

### Bước 4: Mở project

- Mở NetBeans.
- Chọn File → Open Project.
- Chọn thư mục LAB3_MaHoaKhoaCongKhai.
- Chọn Clean and Build.
- Chạy frm_Menu.java hoặc nhấn F6.

### Bước 5: Kết nối SQL Server

| Thông số | Giá trị |
|---|---|
| Server | 127.0.0.1 |
| Port | 14333 |
| Database | LAB3_MaHoaKhoaCongKhai |
| User | lab3_user |
| Password | Mật khẩu đã thiết lập |

Nhấn Test Connection để kiểm tra kết nối.

Các thông số trên tương ứng với môi trường
thực hành của sinh viên và có thể thay đổi
tùy theo cấu hình SQL Server trên máy khác.

### Bước 6: Sử dụng chương trình

Từ giao diện menu chính, lựa chọn chức năng:

- RSA Swing.
- ECC.
- RSA + AES.
- Chữ ký số ECDSA.
- Kết nối SQL Server.
- Xem lịch sử thao tác.

## 10. Kết quả kiểm thử

| STT | Nội dung kiểm thử | Kết quả |
|---|---|---|
| 1 | RSA Console 2048 bit | PASS |
| 2 | RSA Console 3072 bit | PASS |
| 3 | Mã hóa và giải mã RSA Swing | PASS |
| 4 | Mã hóa và giải mã ECC | PASS |
| 5 | Lưu và nạp khóa ECC | PASS |
| 6 | Giải mã ECC bằng khóa sai bị từ chối | PASS |
| 7 | RSA-AES với văn bản trên 1000 ký tự | PASS |
| 8 | Phát hiện bản mã RSA-AES bị sửa | PASS |
| 9 | Ký số ECDSA | PASS |
| 10 | Xác minh chữ ký hợp lệ | PASS |
| 11 | Phát hiện thông điệp bị thay đổi | PASS |
| 12 | Kết nối SQL Server | PASS |
| 13 | Lưu lịch sử thao tác | PASS |
| 14 | Truy vấn lịch sử thao tác | PASS |

Trong quá trình kiểm thử, hệ thống đã ghi nhận
14 bản ghi lịch sử trong bảng dbo.History,
bao gồm các thao tác thành công và thất bại.

Các trường hợp giải mã sai khóa, bản mã bị sửa
và xác minh chữ ký không hợp lệ đều được
hệ thống phát hiện và xử lý.

## 11. Truy vấn kiểm tra lịch sử

```sql
USE LAB3_MaHoaKhoaCongKhai;
GO

SELECT TOP (30)
    Id,
    Algorithm,
    Operation,
    InputLength,
    Success,
    CreatedAt
FROM dbo.History
ORDER BY Id DESC;
GO

SELECT
    Algorithm,
    Operation,
    COUNT(*) AS SoLan
FROM dbo.History
GROUP BY Algorithm, Operation
ORDER BY Algorithm, Operation;
GO
```

## 12. Kết luận

Bài thực hành đã xây dựng thành công ứng dụng
mã hóa khóa công khai bằng Java Swing.

Các chức năng RSA, ECC, hệ mã lai RSA-AES
và chữ ký số ECDSA hoạt động theo yêu cầu
kiểm thử của bài thực hành.

Ứng dụng kết nối thành công với SQL Server,
hỗ trợ lưu trữ và truy vấn lịch sử thao tác,
đồng thời phát hiện các trường hợp dữ liệu
bị thay đổi hoặc sử dụng khóa không phù hợp.

Qua bài thực hành, sinh viên hiểu rõ hơn
nguyên lý mật mã khóa công khai, hệ mã lai,
chữ ký số và vai trò của các kỹ thuật mật mã
trong bảo đảm an toàn thông tin.

---

**Sinh viên thực hiện:** Đào Quốc Trung

**MSSV:** 1150080121

**Trạng thái:** Hoàn thành LAB 13.

