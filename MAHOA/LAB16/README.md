# LAB16 - AN TOÀN MẠNG VỚI PYTHON

## 🔗 Liên kết bài thực hành

- 🎬 [Video demo YouTube](https://youtu.be/u5ZygHKZLRw)
- 💻 [GitHub Repository](https://github.com/Trun26/LAB_AT_BMHTTT)

## 1. Thông tin sinh viên

- **Họ và tên:** Đào Quốc Trung
- **MSSV:** 1150080121
- **Ngành:** Tin học môi trường (THMT)
- **Môn học:** An toàn và bảo mật hệ thống thông tin
- **Bài thực hành:** LAB16 (LAB 6 - An toàn mạng)

## 2. Mục tiêu bài thực hành

- Làm quen với lập trình mạng bằng Python.
- Xây dựng Web Server đơn giản.
- Tìm hiểu giao thức HTTP, TCP, ARP và ICMP.
- Quét mạng và kiểm tra trạng thái các cổng.
- Bắt và phân tích gói tin mạng.
- Thay đổi nội dung gói tin ICMP ở chế độ offline.
- Giám sát tài nguyên hệ thống.
- Xây dựng giao diện Port Scanner bằng Tkinter.

## 3. Công nghệ sử dụng

- Python 3.12
- Visual Studio Code
- Windows 11
- Scapy
- Npcap
- Socket
- Psutil
- Tkinter
- HTTP Server

## 4. Nội dung thực hành

### 4.1. Python cơ bản

- Kiểm tra môi trường và thư viện Python.
- Thực hành các kiến thức Python cơ bản.

### 4.2. Web Server

- Xây dựng Web Server tại 127.0.0.1:8080.
- Xây dựng trang chủ và trang quản trị.
- Xử lý mã trạng thái HTTP 200 và 404.

### 4.3. Network Scanner

- Xác định địa chỉ IP và Gateway.
- Sử dụng ARP để xác định địa chỉ MAC.
- Đối chiếu kết quả với lệnh arp -a.

### 4.4. Network Capture

- Bắt gói tin TCP trên cổng 8080.
- Phân tích địa chỉ nguồn, đích và TCP Flags.

### 4.5. Port Scanner

- Kiểm tra các cổng 80, 443 và 8080.
- Phân biệt trạng thái OPEN và CLOSED.
- Kiểm tra trước và sau khi tắt Web Server.

### 4.6. ICMP

- Bắt gói tin ICMP Echo Request và Echo Reply.
- Lưu gói tin vào icmp_original.pcap.
- Thay đổi payload thành LAB6_MODIFIED.
- Lưu kết quả vào icmp_modified.pcap.

### 4.7. System Monitor

- Giám sát CPU, RAM, Disk và Network.
- Hiển thị thông tin tiến trình.
- Lưu kết quả vào system_monitor.log.
- Thực hiện Monitor Bot ở chế độ offline.

### 4.8. Bài tập mở rộng

- Xây dựng giao diện Port Scanner bằng Tkinter.
- Bổ sung thông số Disk vào Monitor Bot.

## 5. Kết quả thực hành

- [x] Kiểm tra môi trường Python.
- [x] Xây dựng Web Server.
- [x] Network Scanner.
- [x] Network Capture.
- [x] Port Scanner.
- [x] Bắt và chỉnh sửa gói tin ICMP.
- [x] Giám sát tài nguyên hệ thống.
- [x] Monitor Bot Offline.
- [x] Port Scanner GUI.
- [x] Monitor Bot bổ sung Disk.

## 6. Kết luận

Bài thực hành giúp sinh viên hiểu rõ hơn về lập trình
mạng, các giao thức truyền thông, kỹ thuật phân tích
gói tin và giám sát tài nguyên hệ thống bằng Python.

Các thử nghiệm được thực hiện trên localhost hoặc
mạng riêng được phép sử dụng, phục vụ mục đích
học tập và nghiên cứu an toàn mạng.

---

**Sinh viên thực hiện: Đào Quốc Trung - 1150080121**
