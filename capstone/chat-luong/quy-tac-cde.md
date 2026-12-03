# Quy tắc chất lượng cho CDE · Nhóm NhungAnhChang3Chan

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Đầy đủ giá cước chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `hoan_thanh` |
| Ngưỡng | 0 dòng chuyến hoàn thành thiếu `gia_cuoc_vnd` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc 05:45 hằng ngày trước báo cáo doanh thu |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành, Steward dữ liệu doanh thu |
| Phục vụ quyết định | Ngăn thiếu hụt doanh thu khi tổng hợp báo cáo theo kênh |

**Nguồn:** Codex, nhóm rà soát và đồng bộ mức 1 / hành động chặn với `owners.md` và `sla.csv` · **Hành động khi trượt:** chặn

### DQ-R02 · Phát hiện giá cước bất thường

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến `hoan_thanh` có cước, loại trừ cước 0 với `FREE100` |
| Ngưỡng | 0 dòng giá cước âm hoặc dưới 5.000 VND mỗi ngày (trừ chuyến có mã `FREE100`) — đề xuất, chờ Owner duyệt |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc 05:45 hằng ngày trước báo cáo doanh thu |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu doanh thu, Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Phát hiện sai đơn vị hoặc cước bất thường trước khi chốt doanh thu và tính đặc trưng tài xế; đối chiếu nguồn trước khi kết luận |

**Nguồn:** Codex, nhóm rà soát ngoại lệ `FREE100` và đồng bộ mức 2 / hành động cách ly với `sla.csv` · **Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái chuyến đi hợp lệ

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi bản ghi chuyến đi trong ngày |
| Ngưỡng | 0 dòng ngoài tập `('hoan_thanh', 'huy')` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc 05:45 hằng ngày trước `01_stg_chuyen_di.sql` |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính, Trưởng nhóm Phân tích kinh doanh |
| Phục vụ quyết định | Ngăn rơi chuyến hoàn thành có chính tả sai (như `'hoan thanh'`) khỏi `stg_chuyen_di`, bảo toàn số chuyến và doanh thu kênh |

**Nguồn:** Antigravity, @double-n-021 rà soát và khớp ngưỡng/owner với `owners.md` và `sla.csv` · **Hành động khi trượt:** chặn

### DQ-R04 · Nhất quán trạng thái với thứ tự thời gian và thanh toán

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · chuyến `hoan_thanh` có đủ mốc thời gian và chuyến `huy` đối chiếu với `thanh_toan` |
| Ngưỡng | 0 dòng chuyến hoàn thành sai thứ tự thời gian (`ket_thuc_luc < dat_luc`) hoặc chuyến hủy nhưng có thanh toán thành công mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy lúc 05:45 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu chuyến đi, Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Đảm bảo nhất quán vòng đời chuyến đi trước khi tổng hợp `doanh_thu_theo_kenh` và tính `ty_le_huy` trong `dac_trung_tai_xe` |

**Nguồn:** Antigravity, @double-n-021 rà soát và khớp ngưỡng/owner với `owners.md` và `sla.csv` · **Hành động khi trượt:** cách ly

### DQ-R05 · Đầy đủ mã tài xế cho chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · các chuyến đi có `trang_thai = 'hoan_thanh'` (loại trừ chuyến `huy` trước khi có tài xế nhận) |
| Ngưỡng | 0 dòng vi phạm (100% chuyến hoàn thành có `tai_xe_id` khác NULL và không rỗng) mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · chạy lúc 05:45 hằng ngày trước `01_stg_chuyen_di.sql` và 06:45 thứ Hai trước `04_dac_trung_tai_xe.sql` |
| Owner | Trưởng nhóm Quản lý tài xế |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu tài xế, Trưởng khối Vận hành và Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Đối soát sản lượng chuyến hoàn thành để thanh toán thu nhập tài xế và tính đặc trưng `so_chuyen_dat`, `gia_tb_vnd` trong mô hình chấm điểm tài xế tuần |

**Nguồn:** Antigravity, nhóm duyệt phạm vi loại trừ chuyến hủy và ngưỡng 0 dòng · **Hành động khi trượt:** cách ly

### DQ-R06 · Định danh tài xế đúng chuẩn và không trùng mã phụ (-B)

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi bản ghi chuyến đi có `tai_xe_id` khác NULL và không rỗng |
| Ngưỡng | 0 dòng mang `tai_xe_id` sai mẫu `TX` kèm 4 chữ số hoặc chứa hậu tố đăng ký trùng `-B` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy lúc 05:45 hằng ngày và 06:45 sáng thứ Hai trước bước `04_dac_trung_tai_xe.sql` |
| Owner | Trưởng nhóm Quản lý tài xế |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu tài xế, Trưởng khối Vận hành và Nhóm Khoa học dữ liệu |
| Phục vụ quyết định | Ngăn tách đôi lịch sử hoạt động của cùng một tài xế khi tính `ty_le_huy` và `gia_tb_vnd` để xét thưởng tuần và phân bổ chuyến ưu tiên |

**Nguồn:** Antigravity, nhóm đối chiếu quy tắc gộp mã -B từ Golden Record Ngày 3 · **Hành động khi trượt:** cảnh báo

### DQ-R07 · Kênh đặt xe hợp lệ theo danh mục chuẩn

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi bản ghi chuyến đi trong ngày |
| Ngưỡng | 0 dòng ngoài tập `('ung_dung', 'doi_tac', 'doanh_nghiep')` mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · chạy lúc 05:45 hằng ngày trước `03_doanh_thu_theo_kenh.sql` |
| Owner | Trưởng Marketing |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính, Trưởng nhóm Phân tích kinh doanh |
| Phục vụ quyết định | Ngăn tách nhóm báo cáo doanh thu thành các kênh lỗi chính tả (như `'Doi tac'`, `'app'`) làm sai phân bổ ngân sách marketing |

**Nguồn:** Antigravity, @double-n-021 rà soát và khớp ngưỡng/owner với `owners.md` và `sla.csv` · **Hành động khi trượt:** chặn

### DQ-R08 · Chính xác số tiền thanh toán thành công

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `thanh_toan.so_tien` · các giao dịch có `trang_thai = 'thanh_cong'`, loại trừ chuyến có `ma_khuyen_mai` hợp lệ khi `so_tien = 0` |
| Ngưỡng | 0 dòng thanh toán thành công có `so_tien <= 0` (không có mã khuyến mãi) hoặc `0 < so_tien < 5.000` VND mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · chạy lúc 05:45 hằng ngày trước `02_stg_thanh_toan.sql` |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh, Trưởng Marketing |
| Phục vụ quyết định | Phát hiện sớm lỗi đổi đơn vị tiền tệ (VND sang nghìn VND) và số tiền bất hợp lý trước khi lên báo cáo doanh thu |

**Nguồn:** Antigravity, @double-n-021 rà soát ngoại lệ `FREE100` và khớp với `owners.md`, `sla.csv` · **Hành động khi trượt:** chặn

### DQ-R09 · Nhất quán số tiền thanh toán với giá cước chuyến đi

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `thanh_toan.so_tien` · giao dịch `thanh_cong` có `don_vi = 'VND'` đối chiếu với `chuyen_di.gia_cuoc_vnd` qua `chuyen_id` |
| Ngưỡng | 0 dòng thanh toán thành công lệch `chuyen_di.gia_cuoc_vnd` quá 1.000 VND (hoặc trỏ tới chuyến không tồn tại) mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · chạy lúc 05:45 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Steward dữ liệu doanh thu, Trưởng khối Vận hành |
| Phục vụ quyết định | Đảm bảo đối soát khớp giữa sổ vận hành chuyến đi và sổ cổng thanh toán cho quyết định chốt doanh thu và chi trả đối tác |

**Nguồn:** Antigravity, @double-n-021 rà soát đối chiếu hai bảng và khớp với `owners.md`, `sla.csv` · **Hành động khi trượt:** cách ly

### DQ-R10 · Đơn vị tiền tệ thanh toán bắt buộc là VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi giao dịch trong bảng `thanh_toan` |
| Ngưỡng | 0 dòng có `don_vi` khác `'VND'` hoặc trống mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · chạy lúc 05:45 hằng ngày trước `02_stg_thanh_toan.sql` |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Giám đốc Kinh doanh, Trưởng Marketing, Trưởng đội tích hợp đối tác |
| Phục vụ quyết định | Ngăn bản ghi sai đơn vị (như `'nghin_VND'` từ đối tác `HK02`) đi vào `SUM(so_tien)` làm hụt doanh thu báo cáo |

**Nguồn:** Antigravity, @double-n-021 rà soát và khớp ngưỡng/owner với `owners.md`, `nhat-ky-su-co.md` và `sla.csv` · **Hành động khi trượt:** chặn

### DQ-R11 · Kịp thời ghi nhận dữ liệu vào kho

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · mọi bản ghi chuyến đi có mốc thời gian trong ngày |
| Ngưỡng | `<= 5%` chuyến mỗi ngày vào kho trễ quá 2 giờ so với `COALESCE(ket_thuc_luc, dat_luc)` và 0 dòng có mốc thời gian vượt `:ngay_trich` |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · chạy lúc 05:45 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Steward dữ liệu chuyến đi, Trưởng Data Engineering |
| Phục vụ quyết định | Bảo đảm báo cáo doanh thu 06:00 sáng phản ánh đủ dữ liệu phát sinh trong ngày, tránh thiếu lô dữ liệu đến muộn hoặc lệch múi giờ |

**Nguồn:** Antigravity, @double-n-021 rà soát tham số `:ngay_trich` và khớp với `owners.md`, `sla.csv` · **Hành động khi trượt:** cảnh báo

### DQ-R12 · Duy nhất mã định danh chuyến đi

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · toàn bộ bảng `chuyen_di` |
| Ngưỡng | 0 dòng trùng mã `chuyen_id` (0 bản ghi thừa) mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · chạy lúc 05:45 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính, Steward dữ liệu chuyến đi |
| Phục vụ quyết định | Ngăn đếm trùng số chuyến và nhân đôi doanh thu hoặc làm sai `so_chuyen_dat` của tài xế |

**Nguồn:** Antigravity, @double-n-021 rà soát và khớp ngưỡng/owner với `owners.md` và `sla.csv` · **Hành động khi trượt:** cách ly
