# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · Nhóm NhungAnhChang3Chan

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.doi_tac_id | chuyen_di.doi_tac_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.dat_luc | chuyen_di.dat_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_thanh_toan.thanh_toan_id | thanh_toan.thanh_toan_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.don_vi | thanh_toan.don_vi | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.thoi_diem | thanh_toan.thoi_diem | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.chuyen_id | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.chuyen_id | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

> Chọn một thay đổi có thật ở nguồn (ví dụ hệ thống thanh toán bắt đầu ghi một phần `so_tien` theo nghìn đồng,
> hoặc ứng dụng thêm giá trị mới cho `trang_thai`). Lần theo bảng lineage ở trên tới các cột cuối cùng.

**Thay đổi:** Hệ thống thanh toán gửi một phần bản ghi `thanh_toan.so_tien` theo đơn vị `nghin_VND` (ví dụ ghi `74` thay vì `74000`, kiểu số nguyên không đổi nên schema contract không bắt được), đồng thời ứng dụng chuyến đi phát sinh giá trị `chuyen_di.trang_thai = 'hoan thanh'` (thiếu dấu gạch dưới) và `chuyen_di.kenh = 'Doi tac'` hoặc `'app'`.
**Cột hạ nguồn bị ảnh hưởng:** `stg_thanh_toan.so_tien` truyền sai giá trị vào `doanh_thu_theo_kenh.doanh_thu_vnd` (làm doanh thu bị hụt 1.000 lần ở các giao dịch ghi nghìn đồng); qua cạnh `INDIRECT/FILTER` (`01_stg_chuyen_di.sql`) và `INDIRECT/CONDITIONAL` (`04_dac_trung_tai_xe.sql`), các chuyến `trang_thai = 'hoan thanh'` biến mất khỏi `stg_chuyen_di.*`, hụt khỏi `doanh_thu_theo_kenh.so_chuyen` và `doanh_thu_theo_kenh.doanh_thu_vnd`, đồng thời không được tính vào `dac_trung_tai_xe.gia_tb_vnd`. Ngoài ra giá trị `kenh` không chuẩn làm bảng `doanh_thu_theo_kenh` bị tách thêm dòng `Doi tac` và `app` thay vì gộp đúng về `doi_tac` và `ung_dung`.
**Báo cho:** Trưởng khối Tài chính (owner `gia_cuoc_vnd`, `so_tien`, `don_vi`), Trưởng khối Vận hành (owner `trang_thai`), Trưởng nhóm Quản lý tài xế (owner `tai_xe_id`), Trưởng Marketing (owner `kenh`), Giám đốc Kinh doanh (người dùng dashboard `doanh_thu_theo_kenh`), Trưởng nhóm Khoa học dữ liệu (chạy Bước 4) và Steward dữ liệu doanh thu/chuyến đi/tài xế.
**Chặn, cảnh báo hay cách ly:** Chặn bước tổng hợp `doanh_thu_theo_kenh` (Bước 3) khi phát hiện `don_vi != 'VND'` hoặc lệch tổng đối chiếu thanh toán; cách ly các dòng `chuyen_di` có `trang_thai` ngoài danh sách cho phép trước Bước 1 và Bước 4; cảnh báo cho owner khi xuất hiện giá trị `kenh` chưa chuẩn hóa (`Doi tac`, `app`).
**Vì sao:** Sai đơn vị `so_tien` làm lệch trực tiếp số liệu doanh thu báo cáo cho Giám đốc Kinh doanh (thà dashboard ra trễ còn hơn ra số sai); còn lỗi chuỗi `trang_thai` chỉ ảnh hưởng cục bộ vài dòng nên cách ly giúp phần dữ liệu sạch tiếp tục chạy mà vẫn giữ nguyên bằng chứng cho owner xử lý ở nguồn, tránh làm sai điểm thưởng tuần của tài xế.

## Chất lượng cho mô hình

> Bước 4 do nhóm Khoa học dữ liệu chạy mỗi thứ Hai để chấm điểm tài xế (xếp chuyến ưu tiên, thưởng tuần).

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** Trên dữ liệu tuần 48: (1) `gia_tb_vnd` bị kéo tụt mạnh vì dính chuyến giá âm (`-103000`, `-145000`), các chuyến nghi ghi nghìn đồng (`26`–`107` ở đối tác `HK02`), và bỏ sót các chuyến `trang_thai = 'hoan thanh'` qua nhánh `CASE WHEN`; (2) `so_chuyen_dat` và `ty_le_huy` bị tách sai vì tài xế trùng mã hậu tố `-B` (`TX0023-B`, `TX0041-B`), mất 4 chuyến hoàn thành thiếu `tai_xe_id`, và bị đếm dư bởi 3 chuyến trùng `chuyen_id`; (3) `chuyen_cuoi_luc` bị đẩy vọt sang tương lai (`2026-12-29`) ở 2 dòng lỗi ngày kết thúc.
**Lệch giữa lúc huấn luyện và lúc chạy:** Bước 4 (`04_dac_trung_tai_xe.sql`) đọc thẳng bảng gốc `chuyen_di` thay vì đọc qua `stg_chuyen_di`. Nếu nhóm chỉ lọc hoặc chuẩn hóa dữ liệu (`trang_thai`, `gia_cuoc_vnd`, mã tài xế `-B`) ở Bước 1 hoặc trong tập huấn luyện nhưng lại không chạy cùng bước kiểm tra và chuẩn hóa trước Bước 4, các đặc trưng `gia_tb_vnd`, `ty_le_huy`, `so_chuyen_dat` lúc chấm điểm thật mỗi thứ Hai sẽ mang phân phối khác hẳn lúc huấn luyện (train-serve skew) — pipeline vẫn chạy xanh nhưng tài xế bị xếp ưu tiên và tính thưởng tuần sai.
**Quy tắc nào của nhóm nên chạy trước bước 4:** Trước Bước 4 phải chạy bộ quy tắc cổng kiểm ngay trên `chuyen_di`: (1) `gia_cuoc_vnd >= 0` (trừ mã khuyến mãi `FREE100` hợp lệ) và ngưỡng hợp lý chống giá ghi nghìn đồng; (2) `trang_thai` thuộc `('hoan_thanh', 'huy')`; (3) `tai_xe_id` không rỗng với chuyến hoàn thành và đúng định dạng `TX[0-9]{4}` (không hậu tố `-B`); (4) `chuyen_id` duy nhất; (5) `ket_thuc_luc <= :ngay_trich` và `ket_thuc_luc >= dat_luc`.
