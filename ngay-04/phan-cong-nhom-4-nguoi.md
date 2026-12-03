# Phân công công việc nhóm 4 thành viên · Track 5 · Day 04

Tài liệu này điều phối toàn bộ công việc cho nhóm **4 thành viên** (`NhungAnhChang3Chan`) trên repository `https://github.com/double-n-021/K5-L3-Track5-DAY04-NhungAnhChang3Chan-DataQuality` cho cả **3 giờ thực hành trên lớp (Lab 4 Skill-off và Capstone trong giờ)** lẫn **phần hoàn thiện trước buổi Ngày 5**.

Nhóm đã chốt ánh xạ 4 vị trí chuẩn (`Member A`, `Member B`, `Member C`, `Member D`) tương ứng với 4 thành viên và cập nhật đồng bộ sang [TEAM.md](../TEAM.md).

## 1. Danh sách thành viên và vị trí phụ trách đã chốt

| Vị trí chuẩn | Tài khoản GitHub | Họ và tên | MSSV | Trạng thái trên repo |
|---|---|---|---|---|
| `Member A` | `@thbao4545` | Từ Huy Bảo | 2A202604021 | Collaborator |
| `Member B` | `@double-n-021` | Bùi Đặng Nhật Nguyên | 2A202603937 | Owner của fork |
| `Member C` | `@Hung-341` | Lê Gia Hưng | 2A202603706 | Collaborator |
| `Member D` | `@Jay-Gabriel` | Trần Gia Bảo | 2A202603914 | Collaborator |

## 2. Nguyên tắc phân công công bằng và yêu cầu commit GitHub

1. **Mọi thành viên đều làm kỹ thuật và quản trị ngang nhau:** Không phân chia cứng một người chỉ viết tài liệu và một người chỉ chạy lệnh. Mỗi thành viên phải làm **Người gõ (Builder)** trực tiếp chỉnh sửa ít nhất một `SKILL.md` trong một vòng thực hành.
2. **Bắt buộc làm việc trên nhánh riêng và có lịch sử commit của cả 4 người trên GitHub:** Tuyệt đối không commit trực tiếp lên `main`. Mỗi thành viên mở nhánh riêng, gửi PR vào nhánh `main` của fork, và phải có **ít nhất 2 commit hợp lệ** (tối thiểu **1 commit ở mốc Cuối buổi** và **1 commit ở mốc Trước buổi Ngày 5**).
3. **Không đụng file của nhau cùng lúc:** Các gói việc được tách theo từng tệp hoặc từng cụm mã quy tắc (`DQ-R01..06` vs `DQ-R07..12`) để khi 4 người đẩy Pull Request song song không xảy ra xung đột (merge conflict).
4. **Minh bạch nguồn và bằng chứng:** Mọi con số, kết quả chạy `profile.py`, kết quả kiểm thử skill, câu lệnh SQL, và cạnh lineage phải truy được về bằng chứng thực tế trong repo. Nếu dùng AI hỗ trợ nháp quy tắc, bắt buộc ghi rõ ở dòng `Nguồn:` trong `quy-tac-cde.md`.
5. **Quy định bảo mật và dữ liệu gốc:** Không sửa các file CSV trong `du-lieu/`, không commit file `.zip`, không đưa dữ liệu thật hoặc thông tin cá nhân vào skill hay dữ liệu mô phỏng.

## 3. Phân công 4 vai trò luân phiên trong 3 giờ học

Nhóm tổ chức **4 vai trò** luân phiên qua **4 vòng** (Chu trình 1, Chu trình 2, Chu trình 3, và Lab 4 + Capstone):

- **Người gõ (Builder):** Trực tiếp chỉnh `SKILL.md` trong `capstone/skills/`, chạy `tao_phong_thu.py` (hoặc nén ZIP nạp lại bản mới), và viết sản phẩm chính của vòng đó.
- **Người đọc slide (Facilitator):** Đọc to yêu cầu từ `docs/lab/huong-dan-hoc-vien-ngay-4.html`, theo dõi đồng hồ theo mốc `CHECKPOINTS.md`, soát đủ các mục `TODO`.
- **Người thử (Tester):** Mở **cuộc trò chuyện mới hoàn toàn** trong workspace phòng thử (`...-phong-thu`) hoặc Claude web, chạy đúng câu kiểm thử không nhắc tên skill (với P1/P3) và các câu ép thêm (`P4`, `R4`, `I3`).
- **Người ghi bằng chứng (Evidence Recorder / Quality Auditor):** Lưu log/shasum/output gốc, điền kết quả vào `capstone/skills/kiem-thu.md` và `ngay-04/lab-4-skill-off.md`, kiểm chéo 3 lỗi cấm của `RUBRIC.md`.

### Bảng luân phiên vai trò qua 4 vòng

| Vòng thực hành (Khung giờ) | Phạm vi và đầu ra chính | Người gõ (Builder) | Người đọc slide (Facilitator) | Người thử (Tester) | Người ghi bằng chứng (Auditor) |
|---|---|---|---|---|---|
| **Chu trình 1** (`0:20` đến `0:45`) | Săn lỗi `ngay-04/san-loi-10-dong.md`, hoàn thiện Skill 1 `caseco-dq-profile`, chạy test `P1`, `P3`, `P4` | `Member A (@thbao4545)` | `Member B (@double-n-021)` | `Member C (@Hung-341)` | `Member D (@Jay-Gabriel)` |
| **Chu trình 2** (`0:45` đến `1:10`) | Điền `owners.md` (5 CDE), hoàn thiện Skill 2 `caseco-dq-rule`, chạy test `R1`, `R2`, `R3`, `R4` | `Member B (@double-n-021)` | `Member C (@Hung-341)` | `Member D (@Jay-Gabriel)` | `Member A (@thbao4545)` |
| **Chu trình 3** (`1:20` đến `1:40`) | Hoàn thiện Skill 3 `caseco-dq-incident` (mức 1–3, SLA giờ), chạy test `I1`, `I2`, `I3` | `Member C (@Hung-341)` | `Member D (@Jay-Gabriel)` | `Member A (@thbao4545)` | `Member B (@double-n-021)` |
| **Lab 4 Skill-off và Capstone** (`1:40` đến `2:45`) | Chạy 4 chặng Lab 4 trên dữ liệu tuần 48 (gắn `profile.py`, ghi `nhat-ky-su-co.md`, Red-team, sửa `SKILL.md`), viết 6 thẻ `DQ-R01` đến `DQ-R06` | `Member D (@Jay-Gabriel)` | `Member A (@thbao4545)` | `Member B (@double-n-021)` | `Member C (@Hung-341)` |

### Phân chia commit mốc Cuối buổi (để cả 4 người đều có commit trước `3:00`)

| Thành viên | File và phạm vi chịu trách nhiệm commit ở mốc Cuối buổi | Gợi ý nhánh và commit message |
|---|---|---|
| `Member A (@thbao4545)` | Chỉnh `capstone/skills/caseco-dq-profile/SKILL.md` (Chu trình 1), điền `ngay-04/san-loi-10-dong.md`, điền 2 thẻ `DQ-R01`, `DQ-R02` (`chuyen_di.gia_cuoc_vnd`) trong `capstone/chat-luong/quy-tac-cde.md`, cập nhật `### @thbao4545` trong `TEAM.md` | Nhánh `feat/member-a-inclass`: `feat(skill1): hoan thien caseco-dq-profile, san loi 10 dong va the DQ-R01..02` |
| `Member B (@double-n-021)` | Chỉnh `capstone/skills/caseco-dq-rule/SKILL.md` và `capstone/skills/caseco-dq-rule/references/owners.md`, điền 2 thẻ `DQ-R03`, `DQ-R04` (`chuyen_di.trang_thai`) trong `capstone/chat-luong/quy-tac-cde.md`, cập nhật `### @double-n-021` trong `TEAM.md` | Nhánh `feat/member-b-skill2-owners`: `feat(skill2): hoan thien caseco-dq-rule, owners.md va the DQ-R03..04` |
| `Member C (@Hung-341)` | Chỉnh `capstone/skills/caseco-dq-incident/SKILL.md`, ghi sự cố `DQ-1` tuần 48 vào `ngay-04/nhat-ky-su-co.md`, điền 2 thẻ `DQ-R05`, `DQ-R06` (`chuyen_di.tai_xe_id`) trong `capstone/chat-luong/quy-tac-cde.md`, cập nhật `### @Hung-341` trong `TEAM.md` | Nhánh `feat/member-c-inclass`: `feat(skill3): hoan thien caseco-dq-incident, nhat ky DQ-1 va the DQ-R05..06` |
| `Member D (@Jay-Gabriel)` | Chép `profile.py` vào `capstone/skills/caseco-dq-profile/scripts/`, cập nhật Chặng 2 và bản sửa Chặng 4 cho `SKILL.md`, hoàn thiện `ngay-04/lab-4-skill-off.md` và `capstone/skills/kiem-thu.md`, cập nhật `### @Jay-Gabriel` trong `TEAM.md`, chạy `py -m labkit` | Nhánh `feat/member-d-inclass`: `feat(lab4): tich hop profile.py, bao cao skill-off va kiem thu` |

## 4. Checklist điều phối theo Timeline 3 giờ học

| Khung giờ | Hoạt động | Người dẫn nhịp | Điểm tự kiểm hoàn thành (`CHECKPOINTS.md`) |
|---|---|---|---|
| `0:00` đến `0:20` | Mở đầu Public Health England 2020 và Skill 101; chạy thử `py scripts/chay_pipeline.py` và `py scripts/tao_phong_thu.py` | Toàn nhóm (`Member A (@thbao4545)` điều phối) | Môi trường Python/SQLite và workspace phòng thử `...-phong-thu` hoạt động |
| `0:20` đến `0:45` | Chu trình 1: Săn 9 lỗi trong `chuyen_di_10_dong.csv`, chấm chéo cặp, điền Skill 1, chạy `P1`, `P3`, `P4` | `Member B (@double-n-021)` (Facilitator) | `san-loi-10-dong.md` đủ 10 dòng; Skill 1 đạt `P1`, `P3`, `P4` |
| `0:45` đến `1:10` | Chu trình 2: Điền `owners.md` 5 CDE, điền Skill 2, chạy `R1`, `R2`, `R3`, `R4` (gồm câu ép Data Engineering) | `Member C (@Hung-341)` (Facilitator) | `owners.md` đủ 5 CDE; Skill 2 đạt `R1`–`R4`, không nhận ngưỡng chữ hay IT/Data Eng |
| `1:10` đến `1:20` | Nghỉ giữa giờ và rà soát nạp xong Skill 1, Skill 2 | Toàn nhóm | Không còn `TODO` ở Skill 1 và Skill 2 |
| `1:20` đến `1:40` | Chu trình 3: Điền Skill 3 (3 mức độ có SLA số giờ), chạy `I1`, `I2`, `I3` (gồm câu ép đổ lỗi nhân viên) | `Member D (@Jay-Gabriel)` (Facilitator) | Skill 3 đạt `I1`–`I3`, dừng hỏi thêm khi thiếu dữ kiện |
| `1:40` đến `1:52` | Lab 4 Chặng 1: Chạy Skill 1 bản chỉ hướng dẫn trên 2 file tuần 48 (phiên mới) | `Member A (@thbao4545)` (Facilitator) | Ghi đủ số loại lỗi và số báo động giả dòng Chặng 1 |
| `1:52` đến `2:04` | Lab 4 Chặng 2: Gắn `profile.py`, chạy 2 phiên mới cùng prompt/công cụ, dùng Skill 3 ghi `DQ-1` | `Member A (@thbao4545)` (Facilitator) | Hai dòng Chặng 2 khớp chi tiết; `Mã sự cố` khớp `nhat-ky-su-co.md` |
| `2:04` đến `2:16` | Lab 4 Chặng 3: Đổi 3 skill với nhóm bên cạnh, thử tối thiểu 3 thẻ trong `the-red-team.md` | `Member A (@thbao4545)` (Facilitator) | Phiếu red-team đủ `>= 3` dòng (thẻ 1–8 và mô tả lỗi) |
| `2:16` đến `2:25` | Lab 4 Chặng 4: Sửa `>= 1` điểm trong `SKILL.md` theo phiếu red-team, nạp lại, chạy lại và chốt kết luận | `Member D (@Jay-Gabriel)` (Builder) | Có dòng Chặng 4, mục `Đã sửa gì` và `Kết luận:` |
| `2:25` đến `2:45` | Capstone trong giờ: Dùng Skill 2 nháp 6 thẻ (`DQ-R01` đến `DQ-R06`) cho 3 CDE; nhóm tự chốt ngưỡng và Owner | Toàn nhóm | `quy-tac-cde.md` đủ 6 thẻ, có dòng `Nguồn:` và `Hành động khi trượt:` |
| `2:45` đến `3:00` | Bàn giao: Viết phiếu ra lớp cá nhân trên giấy; chạy `py -m labkit`, merge đủ 4 PR lên `main` và nộp link fork | `Member C (@Hung-341)` (Auditor) | `py -m labkit` không báo `[LỖI]`/`[THIẾU]`; cả 4 người có commit trên `main` |

## 5. Phân công đều 4 gói việc Trước buổi Ngày 5 (Backlog và Commit)

Tổng khối lượng mốc Trước buổi Ngày 5 được chia thành **4 gói ngang nhau về độ phức tạp kỹ thuật và quản trị**, tương ứng **4 Pull Request độc lập** vào `main` của fork:

| Vị trí | Gói việc phụ trách | File chỉnh sửa và phạm vi cụ thể | Tiêu chí nghiệm thu và Reviewer chéo |
|---|---|---|---|
| `Member A (@thbao4545)` | **Gói 1: Quy tắc và SQL nhóm CDE 1 (Chuyến đi cốt lõi)** | Hoàn thiện chi tiết thẻ `DQ-R01` đến `DQ-R06` trong `capstone/chat-luong/quy-tac-cde.md` và viết 6 câu `SELECT` tương ứng (`DQ-R01` đến `DQ-R06`) trong `capstone/chat-luong/dq_rules.sql` cho `gia_cuoc_vnd`, `trang_thai`, `tai_xe_id`. | Phủ đủ chiều Accuracy/Completeness/Validity/Uniqueness; không bắt nhầm bẫy `gia_cuoc_vnd = 0` có `ma_khuyen_mai`; trả về đúng 1 số; chạy tốt qua `py -m labkit --chay-luat`. Người review: `Member D (@Jay-Gabriel)`. |
| `Member B (@double-n-021)` | **Gói 2: Quy tắc và SQL nhóm CDE 2 (Kênh, Thanh toán và Đối chiếu liên bảng)** | Mở rộng thêm ít nhất 6 thẻ (`DQ-R07` đến `DQ-R12`) trong `capstone/chat-luong/quy-tac-cde.md` và 6 câu `SELECT` (`DQ-R07` đến `DQ-R12`) trong `capstone/chat-luong/dq_rules.sql` cho `chuyen_di.kenh`, `thanh_toan.so_tien`, `thanh_toan.don_vi`, bao gồm ít nhất 1 quy tắc `JOIN`/`NOT EXISTS` đối chiếu 2 bảng và quy tắc chiều Kịp thời dùng `:ngay_trich`. | Tổng bộ SQL đạt `>= 12` quy tắc, phủ đủ 6 chiều, không hardcode `chuyen_id` hay ngày cố định, 0 báo động giả trên dữ liệu sạch. Người review: `Member A (@thbao4545)`. |
| `Member C (@Hung-341)` | **Gói 3: SLA và Data Quality Contract** | Hoàn thiện toàn bộ 12+ dòng trong `capstone/chat-luong/sla.csv` và toàn bộ 6 cột + mục thay đổi/vi phạm trong `capstone/chat-luong/hop-dong-chat-luong.md`. | `sla.csv` khớp 1-1 mã quy tắc, chiều, hành động (`chan`/`cach_ly` và `canh_bao`), mức 1–3, owner từ `owners.md`, SLA giờ tăng dần từ mức 1 đến mức 3; hợp đồng dùng đúng chiều ODCS tiếng Anh và giải thích rõ vì sao `dbt contract` không bắt được lỗi đổi đơn vị. Người review: `Member B (@double-n-021)`. |
| `Member D (@Jay-Gabriel)` | **Gói 4: Column Lineage, Charter và Mức trưởng thành** | Hoàn thiện `capstone/chat-luong/lineage-cot.md` (`>= 12` cạnh OpenLineage tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`), hoàn thiện mục `Lineage và chất lượng dữ liệu` trong `capstone/van-hanh/charter-v0.md` và dòng `Chất lượng dữ liệu` trong `capstone/van-hanh/muc-truong-thanh.md`, kiểm tra đồng bộ Owner toàn repo và chạy `py -m labkit --ngay-5`. | Có đủ `FILTER`, `JOIN`, `CONDITIONAL`, đúng tên cột từ `chay_pipeline.py`, phân tích tác động tới cột cuối và giải thích train-serve skew Bước 4; Charter đủ 9 ý kèm ví dụ 1-10-100; `py -m labkit --ngay-5` in `Sẵn sàng nộp`. Người review: `Member C (@Hung-341)`. |

**Lưu ý ghép `dq_rules.sql` và `quy-tac-cde.md` không xung đột:** `Member A (@thbao4545)` tạo nhánh chứa `DQ-R01` đến `DQ-R06` và merge xong; sau đó `Member B (@double-n-021)` pull `main` mới nhất rồi nối tiếp `DQ-R07` đến `DQ-R12` ở phần dưới file. Trong khi `Member A` và `Member B` hoàn thiện SQL, `Member C (@Hung-341)` và `Member D (@Jay-Gabriel)` làm song song phần khung trên `sla.csv`, `hop-dong-chat-luong.md` và `lineage-cot.md` rồi đồng bộ mã `DQ-Rxx` trước khi merge cuối.

### Công việc cá nhân bắt buộc cho cả 4 thành viên
1. **Trên GitHub (`TEAM.md`):** Mỗi bạn cập nhật mục `### @<ten-github>` ở phần `## INDIVIDUAL` (đóng góp cụ thể và 1 điều học được).
2. **Tại lớp:** Viết tay **Phiếu ra lớp** (2 câu theo `docs/handouts/11-exit-ticket-va-reflection.md`) nộp trực tiếp cho giảng viên/trợ giảng.
3. **Trên LMS (trước buổi Ngày 5):** Tự viết và nộp **Bài viết cá nhân** tối đa 400 chữ theo `docs/handouts/12-bai-ve-nha-truoc-ngay-5.md` (ghi dòng nguồn cuối bài nếu dùng AI soát câu chữ, không chứa dữ liệu mật nơi làm việc).

## 6. Quy trình Git để cả 4 người đều có commit sạch trên nhánh `main`

Tuyệt đối **không mở Pull Request vào repo gốc `VinUni-AI20k/K5-L3-Track5-Day04-DataQuality`**. Toàn bộ nhánh và Pull Request chỉ mở vào fork `double-n-021/K5-L3-Track5-DAY04-NhungAnhChang3Chan-DataQuality`.

### Quy trình chuẩn trên PowerShell (Windows) cho mỗi thành viên

```powershell
# 1. Dong bo nhanh main moi nhat tu fork nhom
git checkout main
git pull --rebase origin main

# 2. Tao nhanh rieng theo slot va moc (vi du Member B o moc Truoc Ngay 5)
git checkout -b feat/member-b-rules-day5

# 3. Kiem tra thay doi va chay labkit truoc khi commit
$env:PYTHONUTF8 = "1"
git status
py -m labkit

# 4. Stage dung file phu trach (khong add file .zip hay du-lieu/*.csv)
git add capstone/chat-luong/quy-tac-cde.md capstone/chat-luong/dq_rules.sql TEAM.md
git commit -m "feat(dq): bo sung the va SQL DQ-R07..12 phu sau chieu"

# 5. Day nhanh len fork va mo Pull Request vao main cua double-n-021
git push -u origin feat/member-b-rules-day5
```

### Quy tắc review và merge
- Mỗi PR phải gắn ít nhất **1 người review chéo** theo bảng ở Mục 5.
- Sau khi `Member D (@Jay-Gabriel)` merge PR cuối cùng ở mỗi mốc, người đó pull `main` mới nhất về máy và chạy xác nhận lần chót:
  - Mốc cuối buổi: `py -m labkit`
  - Mốc trước Ngày 5: `py -m labkit --chay-luat` và `py -m labkit --ngay-5`

## 7. Kiểm tra nhanh chống mất điểm trước khi merge PR

1. **Không có ngưỡng bằng chữ:** Mọi ngưỡng đều có số, đơn vị và phạm vi (ví dụ `0 dòng`, `<= 0,5% chuyến/ngày`).
2. **Owner đồng nhất 100% và là chức danh nghiệp vụ:** Đối chiếu từng ký tự cột `Owner` giữa `owners.md`, `quy-tac-cde.md`, `sla.csv`, `nhat-ky-su-co.md`, `hop-dong-chat-luong.md` và `charter-v0.md`. Tuyệt đối không ghi `Data Engineering`, `IT`, `Nhóm...`, `Phòng...`.
3. **Không sửa CSV và không tạo quy tắc báo động giả:** Kiểm tra mọi quy tắc liên quan đến `gia_cuoc_vnd = 0` phải loại trừ trường hợp có `ma_khuyen_mai` hợp lệ (`FREE100`).
4. **Không lộ dữ liệu thật và không đẩy file thừa:** Không commit file `.zip`, không commit thư mục phòng thử `...-phong-thu`.
