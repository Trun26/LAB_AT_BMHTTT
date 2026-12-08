
# LAB 11 - MÃ HÓA ĐỐI XỨNG CỔ ĐIỂN

## 1. Thông tin sinh viên

- **Họ và tên:** Đào Quốc Trung
- **MSSV:** 1150080121
- **Môn học:** An toàn và Bảo mật hệ thống thông tin
- **Bài thực hành:** LAB 11 - Mã hóa đối xứng cổ điển

## 2. Mục tiêu bài thực hành

- Tìm hiểu nguyên lý hoạt động của các thuật toán mã hóa cổ điển.
- Xây dựng chương trình mã hóa và giải mã bằng Java.
- Thiết kế giao diện đồ họa bằng Java Swing.
- Thực hiện đọc và lưu bản mã dưới dạng file văn bản.
- Kết nối SQL Server để lưu trữ lịch sử mã hóa và giải mã.
- Tìm hiểu các phương pháp phân tích và tấn công mật mã cổ điển.

## 3. Công nghệ sử dụng

- Ngôn ngữ lập trình: Java 17.
- Môi trường phát triển: Apache NetBeans IDE.
- Giao diện: Java Swing.
- Quản lý thư viện: Maven.
- Cơ sở dữ liệu: Microsoft SQL Server 2022.
- Công cụ quản lý cơ sở dữ liệu: SQL Server Management Studio (SSMS).
- Kết nối cơ sở dữ liệu: JDBC.

## 4. Nội dung thực hành

### 4.1. Mật mã Caesar

- Mã hóa bằng phương pháp dịch chuyển ký tự.
- Giải mã bằng khóa dịch chuyển tương ứng.
- Mở và lưu file bản mã.

Ví dụ:

- Plaintext: HELLO WORLD
- Key: 3
- Ciphertext: KHOOR ZRUOG

### 4.2. Mật mã Vigenère

- Mã hóa và giải mã bằng khóa dạng chuỗi ký tự.
- Sử dụng khóa lặp để dịch chuyển các ký tự trong bản rõ.
- Hỗ trợ mở và lưu file bản mã.

Ví dụ:

- Plaintext: ATTACKATDAWN
- Key: LEMON
- Ciphertext: LXFOPVEFRNHR

### 4.3. Mật mã Rail Fence

- Sắp xếp ký tự theo mô hình đường zigzag.
- Mã hóa và giải mã dựa trên số hàng.
- Hỗ trợ mở và lưu file bản mã.

Ví dụ:

- Plaintext: HELLOWORLD
- Key: 3
- Ciphertext: HOLELWRDLO

### 4.4. Mật mã Playfair

- Xây dựng ma trận khóa kích thước 5x5.
- Mã hóa và giải mã theo từng cặp ký tự.
- Hỗ trợ mở và lưu file bản mã.

Ví dụ:

- Plaintext: INSTRUMENTS
- Key: MONARCHY
- Ciphertext: GATLMZCLRQXA

### 4.5. Mật mã Transposition

- Mã hóa bằng phương pháp hoán vị cột.
- Cho phép nhập khóa theo thứ tự đọc cột.
- Giải mã để khôi phục bản rõ ban đầu.
- Hỗ trợ mở và lưu file bản mã.

Ví dụ:

- Plaintext: BAOMAT
- Key: 2,3,1
- Ciphertext: AAOTBM

### 4.6. Mật mã Autokey

- Sử dụng khóa ban đầu kết hợp với bản rõ để tạo chuỗi khóa.
- Thực hiện mã hóa và giải mã.
- Hỗ trợ mở và lưu file bản mã.

## 5. Nội dung nâng cao

### 5.1. Nâng cao 01 - Tổng hợp các thuật toán

Xây dựng giao diện tổng hợp cho phép lựa chọn một trong sáu thuật toán:

- Caesar.
- Vigenère.
- Rail Fence.
- Playfair.
- Transposition.
- Autokey.

Các chức năng chính:

- Lựa chọn thuật toán bằng ComboBox.
- Hiển thị hướng dẫn nhập khóa tương ứng.
- Mã hóa và giải mã văn bản.
- Kiểm tra dữ liệu đầu vào.
- Mở và lưu file bản mã.
- Kiểm tra kết nối SQL Server.
- Lưu và xem lịch sử mã hóa, giải mã.

### 5.2. Nâng cao 02 - Phân tích và tấn công mật mã

Xây dựng giao diện minh họa ba phương pháp phân tích mật mã:

#### Brute Force Caesar

- Thử toàn bộ 26 khóa Caesar.
- Hiển thị các bản rõ có thể thu được.
- Minh họa khả năng phá mã Caesar khi không biết khóa.

#### Frequency Analysis

- Thống kê số lần xuất hiện của từng chữ cái.
- Tính tỷ lệ phần trăm xuất hiện.
- Hỗ trợ phân tích đặc điểm của bản mã.

#### Known Plaintext Attack (Vigenère)

- Sử dụng bản rõ và bản mã đã biết.
- Suy ra chuỗi khóa tương ứng.

Ví dụ:

- Plaintext: HELLO
- Ciphertext: RIJVS
- Chuỗi khóa suy ra: KEYKE
- Khóa lặp phù hợp: KEY

## 6. Kết nối cơ sở dữ liệu SQL Server

- Tên cơ sở dữ liệu: LAB1_MaHoaCoDien.
- Cổng kết nối: 14333.
- Sử dụng JDBC để kết nối Java với SQL Server.
- Lưu lịch sử thực hiện mã hóa và giải mã.

Bảng history gồm các trường:

| Tên trường | Mô tả |
|---|---|
| id | Mã lịch sử |
| created_at | Thời gian thực hiện |
| algorithm | Thuật toán sử dụng |
| operation | Thao tác mã hóa hoặc giải mã |
| input_text | Nội dung đầu vào |
| result_text | Kết quả xử lý |

## 7. Giao diện menu chính

Xây dựng menu chính giúp người dùng truy cập các chức năng:

- 1.1 Caesar.
- 1.2 Vigenère.
- 1.3 Rail Fence.
- 1.4 Playfair.
- 1.5 Transposition.
- 1.6 Autokey.
- Nâng cao 01 - Tổng hợp.
- Nâng cao 02 - Tấn công.
- Kết nối SQL Server.

## 8. Hướng dẫn chạy chương trình

1. Cài đặt JDK 17 và Apache NetBeans IDE.
2. Cài đặt SQL Server 2022 và SSMS.
3. Mở project LAB1_MaHoaCoDien bằng NetBeans.
4. Tạo cơ sở dữ liệu và bảng lưu lịch sử.
5. Cấu hình thông tin kết nối trong DbConfig.java.
6. Thực hiện Clean and Build Project.
7. Chạy file frm_Menu.java.
8. Lựa chọn chức năng cần thực hiện.

Lưu ý: Cần cấu hình thông tin kết nối SQL Server phù hợp với máy tính đang sử dụng. Không công khai mật khẩu cơ sở dữ liệu trên GitHub.

## 9. Báo cáo thực hành

[Báo cáo Word LAB 11](./1150080121_DaoQuocTrung_THMT_Lab11_MAHOA.docx)

Báo cáo bao gồm quá trình cài đặt môi trường, xây dựng chương trình, thiết kế giao diện, kiểm thử các thuật toán và thực hiện các nội dung nâng cao.

## 10. Video demo

[Video YouTube - LAB 11: Mã hóa đối xứng cổ điển](https://youtu.be/2cl98I0sQw8)

## 11. Kết quả đạt được

- Hoàn thành sáu thuật toán mã hóa cổ điển.
- Xây dựng giao diện riêng cho từng thuật toán.
- Thực hiện chức năng mã hóa và giải mã.
- Thực hiện chức năng mở và lưu file bản mã.
- Xây dựng giao diện tổng hợp các thuật toán.
- Kết nối SQL Server và lưu lịch sử xử lý.
- Minh họa ba phương pháp phân tích mật mã.
- Xây dựng menu điều hướng các chức năng.

## 12. Kết luận

Qua bài thực hành, sinh viên hiểu được nguyên lý hoạt động của các thuật toán mã hóa đối xứng cổ điển, cách xây dựng ứng dụng Java Swing và kết nối cơ sở dữ liệu SQL Server.

Bài thực hành cũng giúp nhận biết những hạn chế về bảo mật của các thuật toán mã hóa cổ điển thông qua các phương pháp phân tích và tấn công mật mã. Các thuật toán này phù hợp với mục đích học tập, không phù hợp để bảo vệ dữ liệu nhạy cảm trong thực tế.
