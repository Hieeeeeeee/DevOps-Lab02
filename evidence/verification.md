# Kết quả kiểm tra thực tế

Kiểm thử local trong lượt triển khai ngày 09/12/2026.

| Kiểm tra | Kết quả thực tế |
|---|---|
| PowerShell bootstrap | Đã tạo `src/`, `tests/`, `docs/`, repo Git và `.gitignore`. SHA của `.gitignore` đã sửa được giữ qua lần chạy lại |
| Đường dẫn dự án tương đối | Từ một thư mục tạm mở bằng `Push-Location`, `-ProjectPath ./fixture` tạo dự án ngay dưới thư mục hiện hành của PowerShell. Chạy lại giữ nguyên SHA của `.gitignore` đã sửa |
| HTTP trên Node.js | `GET /` trả 200 và JSON có các trường metadata, timestamp đọc được. Đường dẫn sai trả 404 |

Docker CLI và engine chưa có trên laptop. Các bước Docker được xác minh bằng [GitHub Actions run 48345783137](https://github.com/Hieeeeeeee/DevOps-Lab02/actions/runs/48345783137) tại commit `c4652f0` trên runner Ubuntu.

| Kiểm tra trên runner | Kết quả thực tế |
|---|---|
| PowerShell | Bootstrap tạo cấu trúc và Git. Lần chạy thứ hai giữ nguyên `.gitignore` đã sửa |
| Docker build và chạy | Image `devops-lab02:ci` build thành công. Container `devops-lab02-ci` chạy và công bố cổng `127.0.0.1:3000` |
| HTTP trong container | `GET /` trả 200 và JSON đúng, Node.js `v22.23.5`, `platform: linux`, timestamp đọc được. `GET /not-found` trả 404 |
| Dọn tài nguyên | Bước ghi log và xóa container thành công |
