# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Nhóm NhungAnhChang3Chan

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | Không phát hiện vi phạm trong các kiểm tra áp dụng. | — |
| 2 | CX1002 | Lỗi | Đầy đủ | `gia_cuoc_vnd` trống khi `trang_thai=hoan_thanh`. | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | `kenh=Doi tac` không thuộc danh mục chuẩn; giá trị chuẩn là `doi_tac`. | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | `ket_thuc_luc=08:05` trước `dat_luc=08:20` cùng ngày. | Data Science |
| 5 | CX1005 | Nghi vấn | Kịp thời | Kết thúc `22/11 09:01`, ghi nhận `25/11 10:15`; trễ 3 ngày 1 giờ 14 phút, chưa có SLA duyệt. | Tài chính |
| 6 | CX1005 | Lỗi | Duy nhất | `chuyen_id=CX1005` xuất hiện ở dòng 5 và 6; chưa xác định bản ghi đúng. | Tài chính |
| 7 | CX1007 | Nghi vấn | Chính xác | `gia_cuoc_vnd=47` VND; cần đối chiếu nguồn và đơn vị. | Tài chính |
| 8 | CX1008 | Lỗi | Hợp lệ | `tai_xe_id=TX0023-B` không theo mẫu TX + 4 chữ số. | Data Science |
| 9 | CX1009 | Lỗi | Nhất quán | `ket_thuc_luc=22/12 09:05` sau `ghi_nhan_luc=22/11 09:06`. | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | `gia_cuoc_vnd=-45000` nằm ngoài miền cước không âm. | Tài chính |

**Cặp chấm chéo là:** Đối chiếu chéo giữa cặp 1 (@thbao4545, @double-n-021) và cặp 2 (@Hung-341, @Jay-Gabriel)
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** Ở dòng 5 (`CX1005` trễ 3 ngày 1 giờ 14 phút) và dòng 7 (`CX1007` giá `47` VND), một cặp cân nhắc xếp vào `Lỗi` (Kịp thời / Chính xác), cặp còn lại xếp `Nghi vấn`; cả nhóm thống nhất chốt `Nghi vấn` cho cả hai dòng vì chưa có ngưỡng SLA chính thức từ Owner và chưa có bảng nguồn đối chiếu cước/đơn vị.
