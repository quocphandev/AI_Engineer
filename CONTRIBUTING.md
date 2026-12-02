# Quy ước làm việc

1. `main` luôn chạy được. Không commit thẳng vào `main`, mọi thay đổi đi qua pull request.
2. Tên nhánh: `loại/mô-tả-ngắn`, ví dụ `feat/loc-log`, `fix/loi-doc-file`, `docs/viet-readme`.
3. Mỗi nhánh làm một việc, sống ngắn (vài ngày), xong thì gộp rồi xóa.
4. Thông điệp commit: `loại: mô tả ngắn, thể mệnh lệnh` (dưới 72 ký tự), ví dụ `feat: thêm lọc log theo mức`.
5. Các loại: `feat` (tính năng), `fix` (sửa lỗi), `docs`, `test`, `refactor`, `chore` (cấu hình, công cụ).
6. Mỗi commit một ý và phải chạy được. Commit nhỏ, thường xuyên, không gộp nhiều việc không liên quan.
7. Không commit bí mật: `.env`, khóa API, mật khẩu. Chỉ commit `.env.example`.
8. Trước khi mở PR: chạy test, `ruff check .`, `ruff format .`; mô tả PR nói rõ làm gì và vì sao.
9. Gộp PR khi CI xanh. Ưu tiên squash để lịch sử `main` gọn.
10. Sửa lỗi lên `main` bằng PR mới hoặc `git revert`, không viết lại lịch sử đã đẩy.
