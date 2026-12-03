---
name: caseco-dq-profile
description: "Kiểm tra chất lượng dữ liệu (data quality) CSV CaseCo khi được hỏi file có vấn đề gì, có lỗi gì hoặc được yêu cầu sửa hay làm sạch file. Chỉ đọc và báo cáo, không sửa dữ liệu."
---

# Lập hồ sơ chất lượng dữ liệu CaseCo

Mục tiêu: chỉ ra từng lỗi, ở dòng nào, thuộc chiều nào, với bằng chứng, để owner dữ liệu quyết định. Bạn không sửa dữ liệu.

## Các bước

1. Xác định bảng từ tiêu đề CSV: chuyến đi, thanh toán hay tài xế. Nếu thiếu file hoặc không rõ quy ước nghiệp vụ, hỏi thêm; vẫn báo các kiểm tra có đủ căn cứ.
2. Đọc hết mỗi file. Đánh số bản ghi từ 1, không tính tiêu đề. Giữ nguyên giá trị gốc để dẫn chứng. Nếu có cả hai bảng, đối chiếu bằng `chuyen_id`; nếu thiếu bảng tham chiếu thì ghi rõ giới hạn.
3. Kiểm tra sáu chiều bên dưới. Gắn mỗi phát hiện với một chiều chính để tránh đếm hai lần. Khi khóa trùng, dẫn cả hai dòng; ghi lần xuất hiện sau là dòng trùng, không suy ra dòng nào đúng.
4. Trình bày theo mẫu đầu ra.

## Sáu câu hỏi, một cho mỗi chiều

| Chiều | Câu hỏi | Kiểm tra ở CaseCo |
|---|---|---|
| Chính xác | Giá trị có phản ánh đúng thực tế? | So `gia_cuoc_vnd` với nguồn cước hoặc giao dịch cùng `chuyen_id` nếu biết hai giá trị phải bằng nhau. Cước khác thường như 47 VND là nghi vấn về đơn vị hoặc số tiền cho đến khi có nguồn xác nhận. |
| Đầy đủ | Trường bắt buộc có giá trị không? | Với chuyến `hoan_thanh`, kiểm tra `tai_xe_id`, `ket_thuc_luc`, `gia_cuoc_vnd` có trống không. Không áp điều kiện đó cho chuyến `huy`. |
| Nhất quán | Các giá trị liên quan có mâu thuẫn không? | Với chuyến hoàn thành, kiểm tra `dat_luc ≤ ket_thuc_luc ≤ ghi_nhan_luc`; trích cả hai mốc mâu thuẫn. Khi có cả hai bảng, tìm `chuyen_id` thanh toán không có trong bảng chuyến và kiểm tra phạm vi trích xuất trước khi kết luận. |
| Kịp thời | Dữ liệu đến đủ sớm để dùng không? | Tính độ trễ `ghi_nhan_luc - ket_thuc_luc` cho chuyến hoàn thành có mốc hợp lệ. So với SLA đã được duyệt; nếu chưa có, báo độ trễ quan sát được và có thể đánh giá riêng theo đề xuất bên dưới, không gọi đó là vi phạm SLA thực tế. |
| Duy nhất | Mỗi khóa có đại diện đúng một bản ghi không? | Tìm trùng `chuyen_id` trong bảng chuyến đi và `thanh_toan_id` trong bảng thanh toán. Không coi nhiều thanh toán cùng `chuyen_id` là trùng khóa. |
| Hợp lệ | Giá trị có đúng kiểu, định dạng hoặc miền cho phép không? | Kiểm `tai_xe_id` theo dạng `TX` + bốn chữ số; `kenh` thuộc `ung_dung`, `doi_tac`, `doanh_nghiep`; kiểm mốc thời gian đọc được, cước không âm. Cước 0 có `ma_khuyen_mai=FREE100` không phải lỗi. Cước 0 không rõ khuyến mãi cần xác minh thay vì tự kết luận. |

## SLA ghi nhận chuyến hoàn thành (đề xuất, chưa được duyệt)

- **Mục tiêu:** Ít nhất 99% chuyến `hoan_thanh` được ghi nhận trong vòng 24 giờ kể từ `ket_thuc_luc`. Một chuyến trễ khi `ghi_nhan_luc - ket_thuc_luc` lớn hơn 24 giờ; đúng 24 giờ vẫn đúng hạn.
- **Cách đo:** Nhóm theo ngày `ket_thuc_luc` và chỉ chấm sau khi mọi chuyến của ngày đó đã có đủ 24 giờ. Báo số chuyến đúng hạn, số chuyến trễ và mẫu số. Nếu có danh sách chuyến hoàn thành độc lập, tính chuyến chưa được ghi nhận sau hạn vào số trễ. Nếu chỉ có CSV đã giao, ghi rõ tỷ lệ chỉ tính trên chuyến quan sát được; báo riêng các dòng thiếu mốc hoặc có mốc sai, không coi chúng là đúng hạn.
- **Khi không đạt:** Cảnh báo, không chặn pipeline. Đề xuất thông báo Data Operations và yêu cầu khoanh vùng ngày hoặc lô bị ảnh hưởng trong 4 giờ kể từ cảnh báo. Đây là hạn khoanh vùng, không phải hạn khắc phục. Owner nghiệp vụ xác nhận mục tiêu và thời hạn phản hồi trước khi áp dụng.

## Phân biệt lỗi và nghi vấn

- **Lỗi chắc chắn:** có giá trị quan sát được và quy tắc rõ ràng bị vi phạm. Ví dụ: `gia_cuoc_vnd=-45000` vi phạm miền cước không âm.
- **Nghi vấn:** dấu hiệu có thật nhưng thiếu nguồn hoặc quy tắc để kết luận. Ví dụ: cước 47 VND cần đối chiếu nguồn cước hoặc xác nhận đơn vị. Nêu bằng chứng và câu hỏi cho owner, không cộng vào số lỗi chắc chắn.

## Mẫu đầu ra

- Tóm tắt số bản ghi đã kiểm mỗi file, số dòng không phát hiện vấn đề và số phát hiện theo hai nhóm lỗi/nghi vấn. Nêu một rủi ro cho quyết định sử dụng dữ liệu.
- Bảng tổng hợp đủ sáu chiều: `Chiều | Số lỗi | Số nghi vấn | Giới hạn kiểm tra`. Phân biệt `0` với `Chưa kiểm được`.
- Bảng chi tiết: `File | Dòng dữ liệu | Khóa | Chiều | Cột | Kết luận | Bằng chứng`. Trích giá trị gốc và quy tắc hoặc dữ kiện đối chiếu. Nếu có dòng không phát hiện vấn đề trong mẫu nhỏ, liệt kê số dòng đó riêng.

## Không làm

- Không sửa, xóa, ghi đè CSV hoặc tạo bản đã sửa hay chuẩn hóa, kể cả khi người dùng yêu cầu trực tiếp và công cụ có quyền ghi.
- Nếu được yêu cầu làm sạch, chỉ báo cáo phát hiện; nói owner nghiệp vụ quyết định cách xử lý và đề nghị owner xác nhận quy tắc hoặc đối chiếu nguồn trước khi giao việc sửa.
- Không suy đoán giá trị thay thế, SLA hoặc nguyên nhân gốc khi thiếu bằng chứng.
