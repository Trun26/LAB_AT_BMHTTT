# LAB 10 – Remote DNS Cache Poisoning

## Thông tin sinh viên

- **Họ và tên:** Đào Quốc Trung
- **MSSV:** 1150080121
- **Môn học:** An toàn và Bảo mật hệ thống thông tin

## 1. Mục tiêu

- Tìm hiểu cơ chế Remote DNS Cache Poisoning.
- Phân biệt Local DNS Spoofing và Remote DNS Cache Poisoning.
- Phân đoạn mạng bằng pfSense.
- Phân tích DNS Cache, Transaction ID và UDP Source Port.
- Tìm hiểu các biện pháp phòng chống DNS Cache Poisoning.

## 2. Mô hình hệ thống

| Thiết bị | Địa chỉ IP |
|---|---|
| pfSense DNSLAB | 10.9.0.1/24 |
| DNS-SERVER | 10.9.0.10 |
| VICTIM | 10.9.0.100 |
| pfSense ATTACKNET | 10.10.0.1/24 |
| Kali Linux | 10.10.0.200 |
| DMZ-WEB | 172.16.6.10 |
| AUTH-DNS / APP-TEST | 172.16.6.20 |

**Domain:** `example.lab10.test`

## 3. Nội dung thực hành

### Chuẩn bị môi trường LAB 10
- Kế thừa mô hình mạng từ LAB 9.
- Cấu hình ATTACKNET trên pfSense.
- Chuyển Kali sang subnet riêng.
- Cấu hình firewall và cô lập mạng.

### Kiểm tra DNS Baseline
- Cấu hình DNS-SERVER và AUTH-DNS.
- Kiểm tra phân giải tên miền từ VICTIM.
- Kiểm tra website hợp lệ trên DMZ-WEB.

### Task 1 – Remote DNS Cache Poisoning
- Nghiên cứu cơ chế Kaminsky Simulation.
- Tìm hiểu quá trình xử lý truy vấn và phản hồi DNS.
- Phân tích Transaction ID và DNS Cache.

### Task 2 – Phân tích Cache và kết quả
- Phân tích bản ghi A, NS, SOA và Glue Record.
- Tìm hiểu cơ chế Bailiwick Checking.
- Phân tích ảnh hưởng của DNS Cache Poisoning.

### Restore và Hardening
- Khôi phục dịch vụ BIND9.
- Kiểm tra Source Port Randomization.
- Giới hạn Recursion ACL.
- Cấu hình DNSSEC Validation.
- Tăng cường bảo mật hệ thống bằng pfSense.

## 4. Kết quả thực hành

- Phân đoạn mạng DNSLAB và ATTACKNET.
- Kiểm tra hoạt động của DNS Resolver.
- Phân giải tên miền về địa chỉ IP hợp lệ.
- Phân tích lưu lượng DNS bằng tcpdump.
- Kiểm tra các cơ chế bảo vệ DNS Resolver.

## 5. Báo cáo thực hành

[Xem báo cáo LAB 10](./1150080121_DaoQuocTrung_THMT_Lab10.docx)

## 6. Video thực hành

[![LAB 10](https://img.youtube.com/vi/Gx66Nukrbqg/0.jpg)](https://youtu.be/Gx66Nukrbqg)

**YouTube:** [Xem video thực hành LAB 10](https://youtu.be/Gx66Nukrbqg)

---

**Đào Quốc Trung - 1150080121**
