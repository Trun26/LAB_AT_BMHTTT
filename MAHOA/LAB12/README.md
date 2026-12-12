# LAB 12 – MÃ HÓA ĐỐI XỨNG HIỆN ĐẠI

## 1. Thông tin sinh viên

- **Họ và tên:** Đào Quốc Trung
- **MSSV:** 1150080121
- **Lớp:** 11_ĐH_THMT
- **Môn học:** An toàn và Bảo mật hệ thống thông tin
- **Bài thực hành:** LAB12 – Mã hóa đối xứng hiện đại

## 2. Link nộp bài

- **GitHub:** https://github.com/Trun26/LAB_AT_BMHTTT
- **YouTube Demo:** https://youtu.be/Q4ahjexuUxQ

## 3. Mục tiêu bài thực hành

- Tìm hiểu các thuật toán mã hóa đối xứng hiện đại.
- Xây dựng chương trình mã hóa và giải mã bằng Java Swing.
- Kết nối ứng dụng với cơ sở dữ liệu SQL Server.
- Xây dựng chức năng đăng ký, đăng nhập và lưu lịch sử thao tác.
- Thực hiện các bài nâng cao AES bằng Java và Python.
- Kiểm thử chức năng mã hóa, giải mã, lưu và mở tệp.

## 4. Công nghệ sử dụng

- Java JDK 17
- Apache NetBeans IDE
- Maven
- Java Swing
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Microsoft JDBC Driver
- Bouncy Castle
- Python 3.12
- Tkinter
- Cryptography

## 5. Nội dung thực hiện

| STT | Nội dung | Trạng thái |
|---|---|---|
| 1 | Mã hóa và giải mã DES | Hoàn thành |
| 2 | Mã hóa và giải mã TripleDES | Hoàn thành |
| 3 | AES-GCM kết hợp đăng ký, đăng nhập | Hoàn thành |
| 4 | Mã hóa và giải mã RC4 | Hoàn thành |
| 5 | Mã hóa và giải mã Twofish | Hoàn thành |
| 6 | Bài nâng cao 01 – AES-256-CTR (Java) | Hoàn thành |
| 7 | Bài nâng cao 02 – AES-256-CBC (Python) | Hoàn thành |
| 8 | Kết nối SQL Server | Hoàn thành |
| 9 | Lưu và hiển thị lịch sử thao tác | Hoàn thành |
| 10 | Xây dựng giao diện Menu tổng hợp | Hoàn thành |

## 6. Cơ sở dữ liệu

**Tên database:** `LAB2_MaHoaHienDai`

Thông tin kết nối:

- Server: `127.0.0.1`
- Port: `14333`
- Username: `lab2_user`

Các bảng dữ liệu:

- `dbo.app_users`: Lưu thông tin tài khoản, salt và giá trị băm mật khẩu.
- `dbo.crypto_history`: Lưu lịch sử đăng ký, đăng nhập, mã hóa và giải mã.

Mật khẩu kết nối SQL Server được nhập trực tiếp khi sử dụng chương trình.

## 7. Hướng dẫn chạy chương trình

### 7.1. Chương trình Java

1. Tải và giải nén project `LAB2_MaHoaHienDai`.
2. Mở project bằng Apache NetBeans.
3. Khởi tạo cơ sở dữ liệu và tài khoản SQL Server từ script SQL.
4. Thực hiện Clean and Build Project.
5. Chạy lớp `week_02.frm_Menu`.
6. Kết nối SQL Server.
7. Chọn thuật toán cần thực hiện trên giao diện Menu.

### 7.2. Chương trình Python

Mở CMD tại thư mục `LAB2_Python`.

Cài đặt thư viện:

`py -m pip install cryptography`

Kiểm thử chương trình:

`py aes_cbc_gui.py --self-test`

Chạy giao diện AES-CBC:

`py aes_cbc_gui.py`

## 8. Kết quả thực hiện

- Mã hóa và giải mã thành công các thuật toán.
- Hỗ trợ văn bản tiếng Việt.
- Lưu và mở tệp bản mã thành công.
- Kiểm tra dữ liệu đầu vào và độ dài khóa.
- Đăng ký và đăng nhập tài khoản thành công.
- Kiểm tra tính toàn vẹn của bản mã AES-GCM.
- Kết nối và lưu lịch sử thao tác vào SQL Server.
- Kiểm thử mã hóa và giải mã văn bản dài.
- Hoàn thành hai bài nâng cao AES-CTR và AES-CBC.
- Xây dựng giao diện Menu tổng hợp các chức năng.

## 9. Kết luận

Bài thực hành đã hoàn thành các nội dung về mã hóa đối xứng hiện đại, xây dựng ứng dụng mã hóa và giải mã bằng Java và Python, kết hợp SQL Server để quản lý tài khoản và lịch sử thao tác.

Các thuật toán DES, TripleDES và RC4 được triển khai nhằm phục vụ mục đích học tập, không khuyến nghị sử dụng trong các hệ thống bảo mật hiện nay.

Thông qua bài thực hành, sinh viên củng cố kiến thức về mật mã học, lập trình ứng dụng, cơ sở dữ liệu và an toàn bảo mật thông tin.

---

**Sinh viên thực hiện:** Đào Quốc Trung – 1150080121
