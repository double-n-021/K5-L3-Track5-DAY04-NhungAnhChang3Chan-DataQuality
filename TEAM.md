# TEAM · Track 5 · Day 04

- **Tên nhóm:** NhungAnhChang3Chan
- **Lớp:** L3 - Track 5
- **Nhóm red-team của chúng tôi trong Lab 4 (nhóm bên cạnh):** (điền trong giờ Lab 4)

## Thành viên

Điền một dòng cho mỗi thành viên. Cột "Phần việc trước Ngày 5" chia bốn mảng: quy tắc SQL (nhóm CDE 1), quy tắc SQL (nhóm CDE 2 và đối chiếu 2 bảng), SLA và hợp đồng, lineage cột và charter. Bảng phân công chi tiết xem tại [ngay-04/phan-cong-nhom-4-nguoi.md](ngay-04/phan-cong-nhom-4-nguoi.md).

| STT | Tên GitHub | Họ và tên (bản riêng) | MSSV (bản riêng) | Phần việc trước Ngày 5 |
|---:|---|---|---|---|
| 1 | thbao4545 | Từ Huy Bảo | 2A202604021 | Member A: Quy tắc và SQL nhóm CDE 1 (`DQ-R01..06` cho `gia_cuoc_vnd`, `trang_thai`, `tai_xe_id`); review phần Member D |
| 2 | double-n-021 | Bùi Đặng Nhật Nguyên | 2A202603937 | Member B: Quy tắc và SQL nhóm CDE 2 (`DQ-R07..12` cho `kenh`, `thanh_toan.so_tien`, `don_vi`, JOIN 2 bảng, `:ngay_trich`); review phần Member A |
| 3 | Hung-341 | Lê Gia Hưng | 2A202603706 | Member C: Bảng SLA (`sla.csv`) và Hợp đồng chất lượng 6 cột ODCS (`hop-dong-chat-luong.md`); review phần Member B |
| 4 | Jay-Gabriel | Trần Gia Bảo | 2A202603914 | Member D: Column Lineage (`lineage-cot.md` >=12 cạnh), Charter (`charter-v0.md`), Mức trưởng thành (`muc-truong-thanh.md`) và tổng kiểm `labkit`; review phần Member C |

## Vai trong ba chu trình và Lab 4

Vai đổi sau mỗi vòng để cả 4 thành viên đều trực tiếp gõ skill và giữ bằng chứng: **Người gõ** (Builder: gõ `SKILL.md` và nạp bản mới), **Người đọc slide** (Facilitator: đọc yêu cầu, giữ giờ), **Người thử** (Tester: chạy câu lệnh kiểm thử trong cuộc trò chuyện mới), **Người ghi bằng chứng** (Auditor: lưu log vào `capstone/skills/kiem-thu.md` và `ngay-04/lab-4-skill-off.md`, đối chiếu rubric).

| Phần | Người gõ | Người đọc slide | Người thử | Người ghi bằng chứng |
|---|---|---|---|---|
| Chu trình 1 · skill hồ sơ | @thbao4545 | @double-n-021 | @Hung-341 | @Jay-Gabriel |
| Chu trình 2 · skill quy tắc | @double-n-021 | @Hung-341 | @Jay-Gabriel | @thbao4545 |
| Chu trình 3 · skill sự cố | @Hung-341 | @Jay-Gabriel | @thbao4545 | @double-n-021 |
| Lab 4 · skill-off và Capstone 3 CDE | @Jay-Gabriel | @thbao4545 | @double-n-021 | @Hung-341 |

## INDIVIDUAL

Mỗi bạn sao chép mục dưới đây và ghi một việc cụ thể mình đã làm cùng một điều mình học được. Bài viết cá nhân nộp riêng trên LMS.

### @thbao4545

- **Họ và tên · MSSV:** Từ Huy Bảo · 2A202604021
- **Phần tôi đã đóng góp:** Hoàn thiện skill `caseco-dq-profile`, ghi bằng chứng P1, điền phiếu săn lỗi 10 dòng, soạn thẻ `DQ-R01`–`DQ-R02` và bổ sung SQL `DQ-R01`, `DQ-R02`, `DQ-R05`, `DQ-R06`.
- **Điều tôi học được:** Qua bài kiểm thử `caseco-dq-profile`, tôi học được rằng dữ liệu bất thường chưa chắc là dữ liệu sai. Ví dụ, cước 47 VND tuy thấp bất thường nhưng vẫn là số không âm. Tôi cần đối chiếu với nguồn cước hoặc xác nhận đơn vị trước khi kết luận đó là lỗi về độ chính xác.

### @double-n-021

- **Họ và tên · MSSV:** Bùi Đặng Nhật Nguyên · 2A202603937
- **Phần tôi đã đóng góp:** Đảm nhận vị trí `Member B`: xây dựng bảng phân công công việc 4 thành viên (`ngay-04/phan-cong-nhom-4-nguoi.md`) và điều phối `TEAM.md`; hoàn thiện Skill 2 `caseco-dq-rule` (`SKILL.md` đạt chuẩn description <= 200 ký tự, bảng kiểm 6 mục, cơ chế tra `owners.md`, từ chối custodian và chống ép ngưỡng) cùng bảng `references/owners.md` 5 CDE từ Catalog Ngày 3; hoàn thiện thẻ quy tắc `DQ-R03`, `DQ-R04` (`chuyen_di.trang_thai`) và nhóm quy tắc `DQ-R07` đến `DQ-R12` (bao gồm đối chiếu liên bảng `chuyen_di`–`thanh_toan`, kiểm tra đơn vị `don_vi = 'VND'`, loại trừ bẫy `FREE100` và tham số `:ngay_trich`) trong `capstone/chat-luong/quy-tac-cde.md` và `capstone/chat-luong/dq_rules.sql`.
- **Điều tôi học được:** Hiểu rõ lý do kiểm tra kiểu dữ liệu thuần túy (`dbt model contract`) bỏ lọt lỗi đổi đơn vị `nghin_VND` và cách kết hợp quy tắc trên miền giá trị, đối chiếu liên bảng với tham số thời gian `:ngay_trich` để bộ SQL chạy tổng quát trên dữ liệu ẩn mà không tạo báo động giả trên chuyến miễn phí hợp lệ.

### @Hung-341

- **Họ và tên · MSSV:** Lê Gia Hưng · 2A202603706
- **Phần tôi đã đóng góp:** Đảm nhận vị trí `Member C`: xây dựng Skill 3 `caseco-dq-incident` (chuẩn hóa quy trình 5 Whys dẫn dữ kiện `D1..Dn`, phân tầng 3 mức sự cố kèm SLA giờ, chặn bẫy đổ lỗi cá nhân và chống ép đóng sự cố sớm), điều tra và lập biên bản sự cố nghiêm trọng nhất tuần 48 (`DQ-1` sai đơn vị `nghin_VND` từ đối tác `HK02`) trong `ngay-04/nhat-ky-su-co.md`, thiết kế 2 thẻ quy tắc `DQ-R05` và `DQ-R06` cho CDE `chuyen_di.tai_xe_id` trong `capstone/chat-luong/quy-tac-cde.md`, đồng thời xây dựng bảng SLA (`capstone/chat-luong/sla.csv`) và Hợp đồng chất lượng dữ liệu chuẩn ODCS (`capstone/chat-luong/hop-dong-chat-luong.md`).
- **Điều tôi học được:** Nắm vững cách phân biệt triệu chứng bề mặt với nguyên nhân gốc ở tầng quy trình/hệ thống khi phân tích sự cố dữ liệu (không dừng ở lỗi con người và biết dừng hỏi thêm khi thiếu dữ kiện); hiểu rõ vì sao kiểm tra schema/kiểu dữ liệu đơn thuần như `dbt model contract` không bắt được lỗi đổi đơn vị tiền tệ (`VND` sang `nghin_VND`) mà bắt buộc phải kết hợp miền giá trị, đối chiếu liên bảng và SLA hành động (`chặn`/`cách ly`/`cảnh báo`) tương xứng mức độ ảnh hưởng tới quyết định kinh doanh.

### @Jay-Gabriel

- **Họ và tên · MSSV:** Trần Gia Bảo · 2A202603914
- **Phần tôi đã đóng góp:** Tích hợp `scripts/profile.py` vào `caseco-dq-profile`, hoàn thiện kiểm thử `P2–P4`, `R1–R4`, thực hiện Red-team + vá `SKILL.md` và lập báo cáo `ngay-04/lab-4-skill-off.md` (mốc cuối buổi); phụ trách Gói 4 gồm `capstone/chat-luong/lineage-cot.md`, `capstone/van-hanh/charter-v0.md` và `capstone/van-hanh/muc-truong-thanh.md` (mốc trước Ngày 5).
- **Điều tôi học được:** Hướng dẫn bằng chữ của AI giỏi phán đoán ranh giới nghiệp vụ (`FREE100`, từ chối sửa CSV, không bịa Owner), còn script Python đảm bảo tính chính xác và lặp lại 100% khi đếm lỗi trên hàng trăm dòng; ngoài ra các cạnh `INDIRECT` (`FILTER`, `CONDITIONAL`) là nơi lỗi dữ liệu làm sai báo cáo và mô hình ML âm thầm nhất dù pipeline vẫn chạy xanh.
