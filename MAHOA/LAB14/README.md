# LAB 14 – DIFFIE-HELLMAN VÀ TCP SOCKET

## 1. Link nộp bài

- **GitHub:** [Mã nguồn và báo cáo LAB14](https://github.com/Trun26/LAB_AT_BMHTTT/tree/main/MAHOA/LAB14)
- **YouTube:** [Video demo LAB14](https://youtu.be/rMkeokLtCBE)

## 2. Thông tin sinh viên

- **Họ và tên:** Đào Quốc Trung
- **MSSV:** 1150080121
- **Lớp:** 11_ĐH_THMT
- **Môn học:** An toàn và bảo mật hệ thống thông tin
- **Bài thực hành:** LAB14 – Diffie-Hellman và TCP Socket

## 3. Mục tiêu bài thực hành

- Tìm hiểu cơ chế trao đổi khóa Diffie-Hellman.
- Tạo khóa bí mật chung giữa Alice và Bob.
- Mã hóa và giải mã DES bằng khóa chung.
- Xây dựng ứng dụng TCP Socket Client – Server.
- Mã hóa thông điệp truyền qua mạng bằng AES-GCM.
- Kết nối SQL Server và lưu trữ lịch sử thao tác.

## 4. Công nghệ sử dụng

- Java JDK 17.
- Apache NetBeans IDE.
- Apache Maven.
- Java Swing.
- Diffie-Hellman, DES, SHA-256 và AES-GCM.
- TCP Socket.
- Microsoft SQL Server.
- SQL Server Management Studio (SSMS).
- JDBC Driver.

## 5. Các chức năng đã thực hiện

### 5.1. Trao đổi khóa Diffie-Hellman

- Tạo cặp khóa cho Alice và Bob.
- Lưu và đọc khóa công khai từ A.pub và B.pub.
- Tính toán khóa bí mật chung.
- So sánh dấu vân tay SHA-256.
- Tạo khóa DES và lưu vào A.txt, B.txt.

### 5.2. Mã hóa và giải mã DES

- Đọc khóa DES của Alice hoặc Bob.
- Mã hóa bản rõ thành bản mã.
- Giải mã bản mã về nội dung ban đầu.
- Lưu và mở bản mã từ tệp văn bản.

### 5.3. TCP Socket Client – Server

- Xây dựng Socket Server và Socket Client trên Console.
- Xây dựng giao diện Client – Server bằng Java Swing.
- Trao đổi khóa Diffie-Hellman khi thiết lập kết nối.
- Mã hóa thông điệp bằng AES-GCM trước khi gửi.
- Giải mã thông điệp tại Server.
- Hiển thị nhật ký truyền nhận dữ liệu.

### 5.4. Kết nối SQL Server

- Kết nối cơ sở dữ liệu LAB4_DHSocket.
- Lưu lịch sử thao tác vào bảng dbo.EventHistory.
- Hiển thị và tải lại lịch sử trên giao diện Java Swing.

## 6. Hướng dẫn chạy chương trình

1. Tải và giải nén project LAB4_DHSocket.
2. Mở project bằng Apache NetBeans.
3. Chạy file SQL để khởi tạo cơ sở dữ liệu và cấu hình tài khoản kết nối.
4. Clean and Build project bằng tổ hợp phím Shift + F11.
5. Chạy frm_Menu.java để mở giao diện chính.
6. Kết nối SQL Server với thông số:
   - Server: 127.0.0.1
   - Port: 14333
   - Database: LAB4_DHSocket
   - User: lab4_user
   - Password: Mật khẩu đã thiết lập trong SQL Server.
7. Chọn chức năng cần thực hiện từ menu.
8. Khi kiểm thử TCP Socket, khởi động Server trước rồi kết nối Client qua cổng 12345.

## 7. Kết quả kiểm thử

| Nội dung kiểm thử | Kết quả |
|---|---|
| Tạo khóa Alice và Bob | Thành công |
| Trao đổi khóa Diffie-Hellman | Thành công |
| So sánh dấu vân tay SHA-256 | Trùng khớp |
| Tạo khóa DES chung | Thành công |
| Mã hóa DES | Thành công |
| Giải mã DES | Thành công |
| TCP Socket Console | Thành công |
| TCP Socket Swing | Thành công |
| Truyền nhận thông điệp AES-GCM | Thành công |
| Kết nối SQL Server | Thành công |
| Lưu và truy xuất lịch sử | Thành công |

Kết quả kiểm thử tổng hợp ghi nhận 14 bản ghi trong bảng dbo.EventHistory, tất cả đều có trạng thái SUCCESS.

## 8. Tài liệu nộp bài

- Báo cáo Word LAB14.
- Mã nguồn project LAB4_DHSocket.
- File SQL cơ sở dữ liệu.
- Video demo chương trình trên YouTube.

## 9. Kết luận

Bài thực hành đã xây dựng thành công ứng dụng trao đổi khóa Diffie-Hellman, mã hóa và giải mã DES, truyền nhận thông điệp qua TCP Socket kết hợp AES-GCM và lưu trữ lịch sử thao tác bằng SQL Server.

DES được sử dụng nhằm phục vụ mục đích học tập. Trong thực tế, cần sử dụng thuật toán mã hóa hiện đại và cơ chế xác thực các bên khi trao đổi khóa.

---

**Sinh viên thực hiện: Đào Quốc Trung – 1150080121**
