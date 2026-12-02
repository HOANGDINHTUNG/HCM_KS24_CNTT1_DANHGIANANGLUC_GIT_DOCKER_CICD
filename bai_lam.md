# Bài làm DevOps – ShopLite

Họ tên: Hoàng Đình Tùng
Mã sinh viên: N24DTCN125
Lớp: HCM-KS24-CNTT1
Repository: https://github.com/HOANGDINHTUNG/HCM_KS24_CNTT1_DANHGIANANGLUC_GIT_DOCKER_CICD

## Pha 1 (không dùng AI) – tự đánh dấu phần đã push trước mốc 1

- [x] 4.1.1 Git
- [x] 4.1.2 Nginx
- [x] 4.1.3 PostgreSQL
- [x] 4.2.1 Dockerfile
- [x] 4.2.2 docker-compose
- [x] 4.2.3 CI

## Pha 2 (được dùng AI)

### Tiến độ có hỗ trợ

- [x] 4.3: Báo cáo và sửa sự cố trong `junior/`, đồng thời sửa pipeline phát hành `release.yml`.

### Báo cáo sự cố hệ thống junior/

| # | Hiện tượng (lỗi gì, xem ở đâu) | Nguyên nhân | Cách sửa | Kiểm chứng bằng lệnh nào |
| --- | --- | --- | --- | --- |
| 1 | `docker compose up --build` không build được API trong `junior/docker-compose.yml`. | `build: ./app` trỏ tới thư mục `junior/app`, không tồn tại. | Đổi build context thành `../app`. | `docker compose --env-file junior/.env.example -f junior/docker-compose.yml -p shoplite-validation config --quiet` và `up --build -d` chạy thành công. |
| 2 | API không kết nối được PostgreSQL; gateway không chuyển tiếp được request. | API dùng cổng DB 5433 và không nằm trong network `data`; Nginx nghe cổng 80 nhưng Compose publish cổng container 8080. | Dùng DB port 5432, nối API vào cả `data` và `backend`, đổi publish thành `8090:80`; thêm healthcheck và chờ dịch vụ healthy. | Stack có ba service healthy; `GET http://localhost:8090/actuator/health` trả HTTP 200; tạo sản phẩm, restart PostgreSQL rồi GET lại vẫn thấy dữ liệu. |

### Pipeline phát hành (release.yml): lỗi đã sửa

Sửa runner `ubuntu-lastest` thành `ubuntu-latest`, chạy Gradle trong thư mục `app`, cấp quyền `packages: write` cho job phát hành và chuẩn hóa tên image GHCR thành chữ thường. Workflow chạy test khi push hoặc mở PR vào `main`; tag `deploy-*` phát hành image sau khi test đạt. GitHub Actions run [46836862998](https://github.com/HOANGDINHTUNG/HCM_KS24_CNTT1_DANHGIANANGLUC_GIT_DOCKER_CICD/actions/runs/46836862998) đã chạy test thành công; job phát hành được bỏ qua vì lần chạy thủ công không dùng tag `deploy-*`.

### Nhật ký dùng AI

| # | Bạn hỏi AI điều gì | AI gợi ý gì | Bạn giữ / sửa / bỏ, vì sao |
| --- | --- | --- | --- |
| 1 | Phân tích và xử lý các sự cố trong `junior/` thuộc mục 4.3. | Sửa đường dẫn build, kết nối network/port và thứ tự khởi động theo healthcheck. | Giữ các sửa đổi sau khi Compose build/run đạt, gateway trả HTTP 200 và dữ liệu còn sau khi restart PostgreSQL. |
| 2 | Sửa pipeline phát hành `release.yml` thuộc mục 4.3. | Sửa runner, thư mục chạy Gradle, quyền đẩy GHCR và chỉ phát hành từ tag `deploy-*`. | Giữ; GitHub Actions run 46836862998 chạy job test thành công. |
