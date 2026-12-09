# Kết quả kiểm tra thực tế

Kiểm thử local trong lượt triển khai ngày 09/12/2026.

| Kiểm tra | Kết quả thực tế |
|---|---|
| PowerShell bootstrap | Đã tạo `src/`, `tests/`, `docs/`, repo Git và `.gitignore`. SHA của `.gitignore` đã sửa được giữ qua lần chạy lại |
| Đường dẫn dự án tương đối | Từ một thư mục tạm mở bằng `Push-Location`, `-ProjectPath ./fixture` tạo dự án ngay dưới thư mục hiện hành của PowerShell. Chạy lại giữ nguyên SHA của `.gitignore` đã sửa |
| HTTP trên Node.js | `GET /` trả 200 và JSON có các trường metadata, timestamp đọc được. Đường dẫn sai trả 404 |

Docker CLI và engine chưa có trên máy. Build và chạy container vẫn cần môi trường Linux có Docker.
