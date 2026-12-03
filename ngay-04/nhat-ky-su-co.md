# Nhật ký sự cố chất lượng dữ liệu · Nhóm NhungAnhChang3Chan

> Mỗi sự cố một mục, đánh mã DQ-1, DQ-2… theo thứ tự. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.
> Đổi dòng tiêu đề dưới đây thành `### DQ-1 · <tên ngắn của sự cố>` rồi điền.

### DQ-1 · Sai đơn vị tiền tệ nghin_VND ở giao dịch thanh toán đối tác HK02

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | DQ-R10 · Đơn vị tiền tệ thanh toán hợp lệ (`thanh_toan.don_vi = 'VND'`) — chưa có cổng chặn trước khi chạy pipeline tuần 48 |
| Phát hiện lúc, bởi | 2026-11-30 06:15 · Kiểm tra hồ sơ dữ liệu tuần 48 bằng `scripts/profile.py` (Lab 4 Chặng 2) |
| Mức độ | 1 · Làm hụt trực tiếp 1.510.488 đồng (~19,0%) doanh thu kênh đối tác trên bảng `doanh_thu_theo_kenh` |
| Owner | Trưởng khối Tài chính |
| SLA | 2 giờ khoanh vùng (mức 1) — tạm chặn cập nhật dashboard doanh thu và cách ly 15 giao dịch sai đơn vị |
| Ảnh hưởng | Bảng `stg_thanh_toan`, `doanh_thu_theo_kenh` (kênh `doi_tac` ghi nhận 6.436.512 đồng thay vì 7.947.000 đồng), báo cáo của Giám đốc Kinh doanh và quyết định phân bổ ngân sách tuần của Trưởng khối Marketing |
| Trạng thái | đang xử lý |

**Dữ kiện:** (D1) Trong `du-lieu/thanh_toan_tuan48.csv` có 15 dòng trạng thái `thanh_cong` (từ `TT480010` đến `TT480271`, ngày 23–28/11/2026) ghi `don_vi = 'nghin_VND'` với tổng `so_tien = 1.512` thay vì `1.512.000` đồng; (D2) Đối chiếu `du-lieu/chuyen_di_tuan48.csv` xác nhận cả 15 chuyến tương ứng đều thuộc `kenh = 'doi_tac'`, `doi_tac_id = 'HK02'`, `trang_thai = 'hoan_thanh'`; (D3) Truy vấn `du-lieu/sql/02_stg_thanh_toan.sql` chỉ lọc `WHERE trang_thai = 'thanh_cong'` mà không kiểm tra hay lọc cột `don_vi`; (D4) Truy vấn `du-lieu/sql/03_doanh_thu_theo_kenh.sql` tính `COALESCE(SUM(t.so_tien), 0) AS doanh_thu_vnd` trực tiếp mà không quy đổi hoặc kiểm tra `don_vi`, làm tổng doanh thu kênh `doi_tac` chỉ đạt 6.436.512 đồng (thiếu 1.510.488 đồng); (D5) Pipeline hiện tại chưa áp dụng cổng kiểm tra Hợp đồng chất lượng dữ liệu tự động trên bảng `thanh_toan` trước giờ chạy 06:00 hằng ngày.

**5 lần vì sao**

1. Vì sao doanh thu kênh `doi_tac` tuần 48 trên bảng `doanh_thu_theo_kenh` bị hụt 1.510.488 đồng và xuất hiện số lẻ bất thường `6.436.512` đồng? Vì 15 giao dịch thanh toán thành công của kênh `doi_tac` chỉ được cộng với tổng giá trị `1.512` thay vì `1.512.000` đồng (D1, D4).
2. Vì sao bước tổng hợp doanh thu lại cộng nguyên giá trị `1.512` vào cột `doanh_thu_vnd`? Vì `03_doanh_thu_theo_kenh.sql` thực hiện `SUM(t.so_tien)` trực tiếp từ `stg_thanh_toan` mà không kiểm tra cột `don_vi` đi kèm (D4).
3. Vì sao 15 bản ghi mang `don_vi = 'nghin_VND'` vẫn đi qua tầng staging vào `stg_thanh_toan`? Vì `02_stg_thanh_toan.sql` chỉ lọc điều kiện `trang_thai = 'thanh_cong'` và giữ nguyên mọi giá trị `don_vi` mà không chặn dòng khác `'VND'` (D3).
4. Vì sao bảng nguồn `thanh_toan` lại phát sinh các dòng ghi theo đơn vị `nghin_VND`? Vì luồng dữ liệu thanh toán đồng bộ từ đối tác `HK02` trong giai đoạn 23–28/11/2026 gửi `so_tien` rút gọn theo nghìn đồng nhưng cổng tiếp nhận không từ chối bản ghi sai chuẩn (D1, D2).
5. Vì sao thay đổi đơn vị tiền tệ từ đối tác `HK02` không bị chặn ngay từ đầu vào trước khi báo cáo chạy lúc 06:00? Vì quy trình tích hợp chưa gắn Hợp đồng chất lượng dữ liệu (Data Quality Contract) bắt buộc báo trước khi đổi đơn vị và chưa có quy tắc SQL tự động chặn pipeline khi `thanh_toan.don_vi <> 'VND'` (D3, D5).

**Nguyên nhân gốc:** Thiếu cổng kiểm tra hợp đồng chất lượng dữ liệu ở đầu vào bảng `thanh_toan` và thiếu điều kiện kiểm soát đơn vị tiền tệ `don_vi = 'VND'` tại bước `02_stg_thanh_toan.sql` trước khi cộng gộp doanh thu · **Nhánh xương cá:** quy trình và hệ thống (thiếu ràng buộc hợp đồng dữ liệu đối tác và thiếu cổng kiểm tra đơn vị tự động trong pipeline)

**Sửa ở nguồn:** Làm việc với đối tác `HK02` và cổng tiếp nhận thanh toán để chuẩn hóa payload bắt buộc gửi `so_tien` tính bằng đồng (`don_vi = 'VND'`), đồng thời ký hợp đồng chất lượng yêu cầu báo trước tối thiểu 14 ngày trước mọi thay đổi kiểu/đơn vị · **Quy tắc mới:** Bổ sung quy tắc `DQ-R10` kiểm tra `thanh_toan.don_vi <> 'VND'` (ngưỡng 0 dòng vi phạm, mức 1, hành động chặn pipeline trước bước `02_stg_thanh_toan.sql`) kèm quy tắc đối chiếu chênh lệch `thanh_toan.so_tien` với `chuyen_di.gia_cuoc_vnd` · **Cần hỏi thêm:** Hỏi Trưởng đội tích hợp đối tác và đầu mối kỹ thuật của đối tác `HK02` nguyên nhân vì sao từ ngày 23/11/2026 chỉ riêng một số giao dịch của `HK02` chuyển sang xuất `don_vi = 'nghin_VND'` (do đối tác nâng cấp API hay lỗi cấu hình bộ chuyển đổi của cổng thanh toán)?
