# LAB 9 - LOCAL DNS ATTACK

## 1. Thông tin sinh viên
- Họ và tên: Đào Quốc Trung
- Môn học: An toàn và bảo mật hệ thống thông tin
- Chủ đề: DNS Spoofing và DNS Cache Poisoning

## 2. Video thực hành
[YouTube - LAB 9 Local DNS Attack](https://youtu.be/8SHTRa2RBd8)

## 3. Báo cáo thực hành
[Download báo cáo LAB 9 (.docx)](./Lab9_DaoQuocTrung.docx)

## 4. Môi trường thực hành
- VMware Workstation
- pfSense Firewall
- Ubuntu Server 24.04
- Kali Linux
- BIND9
- Wireshark

## 5. Mô hình địa chỉ IP

| Thiết bị | Địa chỉ IP |
|---|---|
| pfSense DNSLAB | 10.9.0.1 |
| DNS-SERVER | 10.9.0.10 |
| Victim | 10.9.0.100 |
| Kali Linux | 10.9.0.200 |
| DMZ-WEB | 172.16.6.10 |
| AUTH-DNS | 172.16.6.20 |

## 6. Nội dung thực hành
- Xây dựng mạng DNS-LAB cô lập.
- Cấu hình DNS-SERVER BIND9.
- Kiểm tra phân giải tên miền.
- Phân tích gói tin DNS bằng Wireshark.
- Task 1: Hosts File Redirection.
- Task 2: Direct DNS Spoofing.
- Task 3: DNS Cache Poisoning.
- Khôi phục môi trường và kiểm tra cấu hình phòng thủ.
- Tạo Snapshot LAB9_DONE.

## 7. Kết quả thực hành
- Cấu hình và kiểm tra DNS Server.
- Kiểm tra chuyển hướng bằng Hosts File.
- Khảo sát DNS Spoofing và Cache Poisoning.
- Khôi phục phân giải DNS về địa chỉ hợp lệ.
- Kiểm tra DNS COOKIE và Promiscuous Mode.
- Lưu trạng thái hệ thống sau thực hành.

Task 2, Task 3 và thử nghiệm lại J.3 chưa có đầy đủ minh chứng xác nhận thành công.

## 8. Phạm vi thực hành
Bài thực hành được thực hiện trong môi trường
máy ảo cô lập, phục vụ mục đích học tập và
nghiên cứu an toàn thông tin.
