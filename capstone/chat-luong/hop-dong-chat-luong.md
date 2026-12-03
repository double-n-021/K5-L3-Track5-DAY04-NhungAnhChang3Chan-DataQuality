# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · Nhóm NhungAnhChang3Chan

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** Đội phát triển Ứng dụng đặt xe, Đội phát triển Ứng dụng tài xế và Hệ thống cổng thanh toán (bao gồm luồng tích hợp đối tác ngoài như `HK02`)
**Bên sử dụng:** Trưởng Data Engineering (vận hành pipeline), Trưởng khối Tài chính (báo cáo `doanh_thu_theo_kenh`), Trưởng khối Marketing (phân bổ ngân sách tuần), Nhóm Khoa học dữ liệu (mô hình chấm điểm tài xế `dac_trung_tai_xe`)
**Owner hợp đồng (chức danh):** Trưởng khối Vận hành

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER (số nguyên) | Đồng Việt Nam (`VND`), làm tròn đến hàng đồng | `NULL` khi `trang_thai = 'huy'`; với `trang_thai = 'hoan_thanh'`: từ `5.000` đến `5.000.000` VND, hoặc bằng `0` chỉ khi có `ma_khuyen_mai` hợp lệ (ví dụ `FREE100`), không âm | DQ-R01, DQ-R02 | completeness, accuracy, conformity |
| chuyen_di.trang_thai | TEXT (chuỗi ký tự) | Mã trạng thái chữ thường có dấu gạch dưới (`snake_case`) | Không `NULL`; chỉ thuộc tập đóng `{'hoan_thanh', 'huy'}` (không dùng khoảng trắng như `'hoan thanh'`) | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | TEXT (chuỗi ký tự) | Mẫu định danh `TX` kèm 4 chữ số (`TX0001`–`TX9999`) | Bắt buộc khác `NULL` khi `trang_thai = 'hoan_thanh'` (được phép `NULL` nếu hủy trước khi có tài xế nhận); khớp regex `^TX[0-9]{4}$`, không chứa hậu tố tài khoản trùng `-B` | DQ-R05, DQ-R06 | completeness, uniqueness, conformity |
| chuyen_di.kenh | TEXT (chuỗi ký tự) | Mã kênh đặt xe chữ thường `snake_case` | Không `NULL`; chỉ thuộc tập đóng `{'ung_dung', 'doi_tac', 'doanh_nghiep'}` (không ghi `'Doi tac'` hay `'app'`) | DQ-R07 | completeness, conformity |
| thanh_toan.so_tien | INTEGER (số nguyên) | Đồng Việt Nam (`VND`), cùng đơn vị với `gia_cuoc_vnd` | Khác `NULL`; với `trang_thai = 'thanh_cong'`: số nguyên dương `>= 5.000` VND (trừ chuyến miễn phí hợp lệ) và chênh lệch với `chuyen_di.gia_cuoc_vnd` của cùng `chuyen_id` không quá `1.000` VND | DQ-R08, DQ-R09 | accuracy, consistency, conformity |
| thanh_toan.don_vi | TEXT (chuỗi ký tự) | Mã đơn vị tiền tệ chuẩn ISO viết hoa 3 ký tự | Không `NULL`; bắt buộc bằng `'VND'` cho mọi giao dịch nội địa và đối tác (cấm ghi `'nghin_VND'` hay đơn vị rút gọn) | DQ-R10 | conformity, consistency |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Trưởng khối Tài chính (đối với vi phạm trên bảng `thanh_toan` làm lệch doanh thu) hoặc Trưởng khối Vận hành (đối với vi phạm trên bảng `chuyen_di`)
**dbt contract có bắt được đổi đơn vị không:** Không. Model contract của dbt chỉ kiểm tra tên cột, kiểu dữ liệu vật lý (data type) và ràng buộc cấp schema như `NOT NULL` tại thời điểm build; khi đối tác đổi `so_tien` từ `160000` (đồng) sang `160` (nghìn đồng), giá trị vẫn là kiểu `INTEGER` hợp lệ nên dbt contract hoàn toàn cho qua. Để bắt được lỗi đổi đơn vị, bắt buộc phải dùng phần Miền giá trị hợp lệ và Quy tắc chất lượng dữ liệu trong hợp đồng trên: kiểm tra cứng `thanh_toan.don_vi = 'VND'` (`DQ-R10`), kiểm tra ngưỡng tối thiểu hợp lý `>= 5.000` VND (`DQ-R08`) và đối chiếu chênh lệch liên bảng với `chuyen_di.gia_cuoc_vnd` (`DQ-R09`).

> Gợi ý cho câu cuối: dbt model contract kiểm tên cột và kiểu dữ liệu lúc build. Nếu `so_tien` vẫn là số nguyên
> nhưng tính theo nghìn đồng thì sao? Phần nào của hợp đồng ở trên mới bắt được?
