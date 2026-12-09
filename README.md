# Lab 02 — Toolchain, tự động hóa và CALMS

Bài thực hành dùng PowerShell để chuẩn bị dự án theo cùng một quy trình rồi đóng gói một HTTP service với Docker. API dùng thư viện chuẩn của Node.js nên không cần tải gói npm. Container dùng Node.js 22 và chạy bằng tài khoản `node`.

## Kiểm tra công cụ và chạy script

Mở PowerShell tại thư mục dự án. Kiểm tra VS Code, Git, Node.js và Docker. Với Docker, chạy thêm `docker info` để kiểm tra engine sau khi CLI hiển thị số phiên bản.

```powershell
code --version
git --version
node --version
docker --version
docker info
.\setup-dev-env.ps1
```

Script tạo `src/`, `tests/`, `docs/` và khởi tạo Git khi cần. Chạy lại vẫn giữ nội dung `.gitignore` và các file hiện có. Để thử trên thư mục riêng, chạy `.\setup-dev-env.ps1 -ProjectPath .\demo-project`. Nhóm có thể đưa script vào tài liệu onboarding và đo thời gian từ lúc clone đến khi chạy được API.

## Chạy ứng dụng

```powershell
npm.cmd run check
npm.cmd start
```

Từ terminal khác, chạy `curl.exe --fail http://127.0.0.1:3000/`. Kiểm tra HTTP 200 và các trường `message`, `lab`, `timestamp`, `node_version`, `platform`. Dừng Node local trước khi dùng cùng cổng với Docker.

```powershell
docker build --tag devops-lab02:local .
docker run --detach --name devops-lab02 --publish 127.0.0.1:3000:3000 devops-lab02:local
docker ps --filter name=devops-lab02
curl.exe --fail http://127.0.0.1:3000/
docker stop devops-lab02
docker rm devops-lab02
```

Khi chạy image Linux, trường `platform` phải là `linux`, dù client gửi yêu cầu từ Windows. Team dùng cùng image để giảm sai khác phiên bản runtime. Thời điểm trả lời và kiến trúc phần cứng vẫn có thể khác nhau.

## Toolchain map

```mermaid
flowchart LR
    Plan["Plan · GitHub Projects"] --> Code["Code · Git, GitHub, VS Code"]
    Code --> Build["Build · npm, Maven"]
    Build --> Test["Test · Postman, Newman, SonarQube"]
    Test --> Release["Release · Nexus, Docker Hub"]
    Release --> Deploy["Deploy · Docker, Terraform, Ansible"]
    Deploy --> Operate["Operate · Prometheus, Grafana"]
    Operate --> Plan
    CI["Điều phối · GitHub Actions, Jenkins"] -.-> Build
    CI -.-> Deploy
```

| Giai đoạn | Công cụ | Ví dụ trong môn | Mục đích |
|---|---|---|---|
| Plan | GitHub Projects | Capstone | Quản lý đầu việc |
| Code | Git, GitHub, VS Code | Lab 01, 02, 05 | Sửa mã, quản lý phiên bản và review |
| Build | npm, Maven | Lab 02, 07 | Chạy lệnh Node và đóng JAR |
| Test | Postman, Newman, SonarQube | Lab 06, 07 | Xác minh API, phân tích mã |
| Release | Nexus, Docker Hub | Lab 07, 08 | Lưu JAR và image |
| Deploy | Docker, Terraform, Ansible | Lab 02, 03, 04, 08 | Chạy container, tạo và cấu hình hạ tầng |
| Operate | Prometheus, Grafana | Capstone | Thu thập và xem số đo |
| Điều phối | GitHub Actions, Jenkins | Lab 01, 07, 08 | Chạy quy trình theo sự kiện |

## Tự đánh giá cá nhân

Phạm vi đánh giá là repo thực hành hiện tại. Biện pháp cải thiện được đề xuất để thử trong lần thực hành kế tiếp.

| Nguyên tắc | Điểm / 5 | Căn cứ |
|---|---:|---|
| Culture | 2 | Quy trình thao tác được ghi lại. Chưa có đánh giá đồng đội trong bài này |
| Automation | 3 | Script tạo cấu trúc và kiểm tra công cụ |
| Lean | 3 | Dùng một mô tả runtime, HTTP service không có gói phụ thuộc ngoài |
| Measurement | 2 | Có kiểm tra phản hồi HTTP, chưa có số đo onboarding nhiều máy |
| Sharing | 3 | Có README lặp lại được và sơ đồ dùng chung |
| **Tổng** | **13/25** | |

1. Nhờ đồng đội chạy lại từ bản clone mới và ghi số phút đến khi nhận HTTP 200.
2. Đo kích thước image cùng thời gian build lần đầu và lần build dùng cache để xác định bước tốn thời gian.
3. Dùng một checklist review README và ghi lại lỗi đầu tiên khi chạy trên máy khác.

## Minh chứng

Thu ảnh phiên chạy thật theo đề gồm phiên bản công cụ, script, kết quả Docker build, container trả JSON, sơ đồ và bảng CALMS. Ảnh build hoặc chạy Docker chỉ ghi nhận khi Docker engine đã thực hiện thành công. File họ tên và MSSV dùng riêng khi nộp Classroom.
