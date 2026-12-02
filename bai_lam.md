# Bài làm DevOps – ShopLite

Họ tên: Hoàng Đình Tùng
Mã sinh viên: N24DTCN125
Lớp: HCM-KS24-CNTT1
Repository: https://github.com/HOANGDINHTUNG/HCM_KS24_CNTT1_DANHGIANANGLUC_GIT_DOCKER_CICD

## Pha 1 (không dùng AI) – tự đánh dấu phần đã push trước mốc 1

- [ ] 4.1.1 Git - [ ] 4.1.2 Nginx - [ ] 4.1.3 PostgreSQL
- [ ] 4.2.1 Dockerfile - [ ] 4.2.2 docker-compose - [ ] 4.2.3 CI

## Pha 2 (được dùng AI)

### Tiến độ có hỗ trợ

- [x] 4.1.1 Git: merge, revert, bỏ theo dõi tệp bí mật và push tag v2.0.0.
- [x] 4.1.2 Nginx: đúng cấu hình, HTTP 200, chạy lại script thành công.
- [x] 4.1.3 PostgreSQL: đúng cấu hình, kết nối cổng 5435, dữ liệu còn sau khi chạy lại.
- [x] 4.2.1 Dockerfile: build và test đạt, image 308,62 MB, UID 1001, health UP với profile local.
- [ ] 4.2.2 Docker Compose.
- [ ] 4.2.3 CI.

### Báo cáo sự cố hệ thống junior/

| #   | Hiện tượng (lỗi gì, xem ở đâu) | Nguyên nhân | Cách sửa | Kiểm chứng bằng lệnh nào |
| --- | ------------------------------ | ----------- | -------- | ------------------------ |
| 1   |                                |             |          |                          |
| 2   |                                |             |          |                          |

### Pipeline phát hành (release.yml): lỗi đã sửa

### Nhật ký dùng AI

| #   | Bạn hỏi AI điều gì                                    | AI gợi ý gì                                                                                                       | Bạn giữ / sửa / bỏ, vì sao                                                                                            |
| --- | ----------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| 1   | Đọc đề và hỗ trợ khởi tạo repository từ bundle đề 03. | Kiểm tra bundle, hai nhánh và repository trên GitHub trước khi push.                                              | Giữ lịch sử gốc của bundle; không ghi đè lịch sử khác đang có trên GitHub.                                            |
| 2   | Hỗ trợ hoàn thành mục 4.1.1 theo từng yêu cầu.        | Merge giữ cả hai dòng changelog, revert commit tắt test, ngừng theo dõi secrets.properties và bổ sung .gitignore. | Giữ merge commit và revert để bảo toàn lịch sử; kiểm tra test bằng JDK 17 và quy tắc ignore trước khi gắn tag v2.0.0. |
| 3 | Hỗ trợ viết script Nginx và PostgreSQL ở mục 4.1.2, 4.1.3. | Tạo lại container cùng tên, giữ volume dữ liệu PostgreSQL. | Giữ; kiểm tra hai lần chạy, HTTP 200, mount chỉ đọc, kết nối cổng 5435 và dữ liệu trong volume. |
| 4 | Hỗ trợ đóng gói ứng dụng ở mục 4.2.1. | Build bằng Gradle/JDK 17; chỉ chép jar sang JRE 17 và chạy bằng UID 1001. | Giữ; docker build -t shoplite app đạt, chạy profile local có health UP, image dưới 350 MB và không chứa JDK/Gradle/mã nguồn. |
