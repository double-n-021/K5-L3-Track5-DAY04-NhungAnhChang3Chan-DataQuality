# Quy tắc chất lượng cho CDE · Nhóm …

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

### DQ-R01 · …

| Trường | Giá trị |
|---|---|
| Chiều | … |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · … |
| Ngưỡng | … |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc … |
| Owner | … |
| Khi trượt | … |
| Phục vụ quyết định | … |

**Nguồn:** … · **Hành động khi trượt:** …

### DQ-R02 · …

| Trường | Giá trị |
|---|---|
| Chiều | … |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · … |
| Ngưỡng | … |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc … |
| Owner | … |
| Khi trượt | … |
| Phục vụ quyết định | … |

**Nguồn:** … · **Hành động khi trượt:** …

### DQ-R03 · …

| Trường | Giá trị |
|---|---|
| Chiều | … |
| CDE và phạm vi | `chuyen_di.trang_thai` · … |
| Ngưỡng | … |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc … |
| Owner | … |
| Khi trượt | … |
| Phục vụ quyết định | … |

**Nguồn:** … · **Hành động khi trượt:** …

### DQ-R04 · …

| Trường | Giá trị |
|---|---|
| Chiều | … |
| CDE và phạm vi | `chuyen_di.trang_thai` · … |
| Ngưỡng | … |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy lúc … |
| Owner | … |
| Khi trượt | … |
| Phục vụ quyết định | … |

**Nguồn:** … · **Hành động khi trượt:** …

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
