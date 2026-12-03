# Charter quản trị dữ liệu CaseCo · v0 · Nhóm NhungAnhChang3Chan

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): Trưởng Văn phòng Governance (Chủ tịch Hội đồng dữ liệu) chịu trách nhiệm chung về khung vận hành catalog; từng bộ dữ liệu trong catalog do một chức danh nghiệp vụ cụ thể làm owner (không giao cho Data Engineering hay IT).
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): `11/11` bộ dữ liệu (`100%`: owner `11/11`, mô tả đã duyệt `11/11`, dữ liệu cá nhân `11/11`), đo ngày `2026-12-02` bằng `python3 -m labkit` trên 11 bộ dữ liệu lõi của pipeline doanh thu và dữ liệu tài xế CaseCo.
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): Trước ngày `2027-03-02`, đạt độ phủ "đủ cả ba" `>= 90%` cho toàn bộ các bảng Tier-1 phục vụ báo cáo tài chính, vận hành và marketing; kèm chỉ số chất lượng: `>= 95%` bảng qua kiểm tra chọn mẫu hằng tháng khớp đúng schema và đơn vị tiền tệ thực tế, `0` mô tả `[AI, chưa duyệt]` tồn quá 14 ngày và `100%` bộ dữ liệu xuất hiện trong lineage tự động phải có dòng trong catalog.
- Quy tắc mô tả do AI viết: Mọi mô tả bảng/cột hoặc thuật ngữ do AI gợi ý khi chưa có người rà soát phải bắt đầu bằng tiền tố `[AI, chưa duyệt]` và không được tính vào "mô tả đã duyệt" khi đo độ phủ. Steward phải đối chiếu lại SQL và dữ liệu thực tế trước khi bỏ tiền tố (khi bỏ tiền tố, Steward chịu trách nhiệm như tự viết). AI không được tự chọn owner, steward, cột dữ liệu cá nhân hay CDE; không đưa giá trị dữ liệu cá nhân thật vào prompt.
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): Steward hoặc đại diện khối nghiệp vụ đề xuất (`Nháp`) → Steward miền kiểm tra đủ 3 thành phần (sự kiện, khoảng thời gian, hệ thống nguồn), phần loại trừ và đối chiếu với SQL (`Chờ duyệt`) → Người duyệt đúng tầng ký ban hành: `Owner của mảng` nếu thuật ngữ chỉ dùng nội bộ 1 khối, hoặc `Chủ tịch Hội đồng dữ liệu` nếu dùng chung nhiều khối (không ghi chung chung là "Hội đồng") → chuyển trạng thái `Đã duyệt` kèm số phiên bản và ngày hiệu lực.
- Nhịp rà lại catalog và glossary: Steward rà soát hằng tháng và ngay khi có thay đổi schema/pipeline (hoặc khi `python3 scripts/lineage.py --ghi` cảnh báo bộ dữ liệu mới chưa có trong catalog); Chủ tịch Hội đồng dữ liệu cùng các Owner nghiệp vụ rà soát và ký xác nhận toàn diện hằng quý.
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: Có thể bị làm đẹp bằng cách dùng AI sinh mô tả hàng loạt rồi gỡ `[AI, chưa duyệt]` mà không kiểm chứng thực tế, viết mô tả sáo rỗng, gán đại owner cho đội kỹ thuật, hoặc loại bớt bảng đang thiếu khỏi catalog để giữ tỷ lệ `100%`. Nhóm chặn bằng 4 lớp: (1) chỉ đếm mô tả đã bỏ tag `[AI, chưa duyệt]`; (2) đối chiếu tự động giữa `lineage.py` và catalog để phát hiện bảng bị bỏ sót; (3) kiểm tra chọn mẫu ngẫu nhiên hằng tháng đối chiếu mô tả với SQL/dữ liệu thật; (4) Owner nghiệp vụ ký xác nhận định kỳ hằng quý.

## Lineage và chất lượng dữ liệu

- Owner chương trình chất lượng dữ liệu (chức danh): Chủ tịch Hội đồng dữ liệu
- CDE trọng yếu và số quy tắc của mỗi CDE: Tổng 12 quy tắc (`DQ-R01`–`DQ-R12`) trong `capstone/chat-luong/quy-tac-cde.md` phủ 6 chiều chất lượng cho các CDE trọng yếu: `chuyen_di.gia_cuoc_vnd` (2 quy tắc: `DQ-R01`, `DQ-R02`), `chuyen_di.trang_thai` (2 quy tắc: `DQ-R03`, `DQ-R04`), `chuyen_di.tai_xe_id` (2 quy tắc: `DQ-R05`, `DQ-R06`), `chuyen_di.kenh` (1 quy tắc: `DQ-R07`), `thanh_toan.so_tien` (2 quy tắc: `DQ-R08`, `DQ-R09`), `thanh_toan.don_vi` (1 quy tắc: `DQ-R10`), `chuyen_di.ghi_nhan_luc` (1 quy tắc: `DQ-R11`) và `chuyen_di.chuyen_id` (1 quy tắc: `DQ-R12`).
- Mức sự cố 1/2/3 và SLA khoanh vùng: Định nghĩa khớp 1-1 trong `capstone/chat-luong/sla.csv` — Mức 1 (nghiêm trọng: sai đơn vị `nghin_VND`, sai `so_tien <= 0`, thiếu `gia_cuoc_vnd`, giá trị `trang_thai`/`kenh` ngoài danh sách): SLA khoanh vùng 2 giờ; Mức 2 (trung bình: cước âm/quá nhỏ, lệch đối chiếu hai bảng, thiếu/trùng mã tài xế `-B`, trùng `chuyen_id`): SLA khoanh vùng 8 giờ; Mức 3 (nhẹ: trễ nhịp ghi nhận `ghi_nhan_luc > 2 giờ` hoặc lỗi cục bộ không chặn ngày): SLA khoanh vùng 24 giờ.
- Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: Các quy tắc liên quan trực tiếp tới thiếu/sai số tiền hoặc sai danh mục phân nhóm báo cáo doanh thu (`DQ-R01` thiếu `gia_cuoc_vnd`, `DQ-R03` `trang_thai` sai miền, `DQ-R07` `kenh` sai miền, `DQ-R08` `so_tien <= 0` hoặc quá nhỏ, `DQ-R10` `don_vi != 'VND'`) đặt mức **chặn** vì thà báo cáo ra trễ còn hơn đưa số sai 1.000 lần hoặc tách nhóm sai lên dashboard của Giám đốc Kinh doanh; các lỗi ở từng dòng cần đối chiếu (`DQ-R02` cước âm/quá nhỏ ở `chuyen_di`, `DQ-R04` mâu thuẫn thời gian/hủy có thanh toán, `DQ-R05` thiếu `tai_xe_id`, `DQ-R09` lệch `so_tien` vs `gia_cuoc_vnd`, `DQ-R12` trùng `chuyen_id`) dùng **cách ly** để cô lập bản ghi vi phạm mà vẫn cho dòng sạch chạy tiếp; còn các lỗi cục bộ không cần dừng lô ngày (`DQ-R06` `tai_xe_id` sai mẫu/hậu tố `-B`, `DQ-R11` trễ nhịp ghi nhận `> 2 giờ`) dùng **cảnh báo** để đội vận hành xử lý trong ca mà không tắt luật vì bị chặn giả hằng ngày.
- Lineage cột và thay đổi nguồn nguy hiểm nhất: Đã lập bản đồ đầy đủ tại [capstone/chat-luong/lineage-cot.md](../chat-luong/lineage-cot.md) gồm các cạnh `DIRECT` và `INDIRECT` (`FILTER`, `JOIN`, `GROUP_BY`, `CONDITIONAL`) tới cả `doanh_thu_theo_kenh` và `dac_trung_tai_xe`. Hai thay đổi nguồn nguy hiểm nhất là: (1) hệ thống thanh toán đổi `thanh_toan.so_tien` sang đơn vị `nghin_VND` mà giữ nguyên kiểu số nguyên (làm hụt doanh thu 1.000 lần nhưng vượt qua schema contract); (2) ứng dụng đổi chuỗi `chuyen_di.trang_thai` (ví dụ `'hoan thanh'`) làm chuyến biến mất âm thầm qua cạnh `FILTER` ở Bước 1 và sai lệch đặc trưng `gia_tb_vnd` qua cạnh `CONDITIONAL` ở Bước 4.
- Hợp đồng với bên cung cấp: số ngày báo trước khi đổi kiểu hoặc đơn vị: Bên cung cấp (đội Ứng dụng chuyến đi và hệ thống Thanh toán) phải thông báo trước tối thiểu 14 ngày trước khi thay đổi kiểu dữ liệu, đơn vị tiền tệ hoặc danh sách giá trị hợp lệ; chi tiết 6 cột CDE và cơ chế chặn được quy định tại `capstone/chat-luong/hop-dong-chat-luong.md`.
- Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt): Tại CaseCo, chi phí **1** (phòng ngừa) là kiểm tra đơn vị `don_vi = 'VND'` và danh sách `trang_thai` ngay tại cổng nhận nguồn trước khi lưu CSV; chi phí **10** (sửa sớm) là cách ly dòng lỗi ở bước `stg_chuyen_di`/`stg_thanh_toan` và chạy lại pipeline trong ca 06:00 trước khi đẩy lên báo cáo; chi phí **100** (để lọt) là để dữ liệu `nghin_VND`, giá âm hoặc mã `TXxxxx-B` lọt lên dashboard của Giám đốc Kinh doanh và bảng `dac_trung_tai_xe` ngày thứ Hai, buộc Kế toán phải đối soát lại doanh thu nhiều tuần và bộ phận Vận hành phải xử lý khiếu nại, bù thưởng cho tài xế bị chấm điểm oan.
- Kết quả do trợ lý AI nháp được duyệt thế nào (skill caseco-dq-rule, caseco-dq-incident): Trợ lý AI dùng `caseco-dq-rule` và `caseco-dq-incident` chỉ được phép nháp thẻ quy tắc (đánh dấu ngưỡng là "đề xuất"), sinh truy vấn SQL `SELECT` kiểm thử, gom dữ kiện có dẫn nguồn (`D1`, `D2`...) và dừng hỏi khi thiếu dữ kiện; AI tuyệt đối không tự chốt ngưỡng, không tự gán Owner (đặc biệt cấm gán Data Engineering/IT), không bịa nguyên nhân gốc kiểu "nhân viên nhập sai" và không sửa CSV. Steward kiểm tra tính đúng của SQL/dữ kiện, Owner nghiệp vụ ký duyệt ngưỡng và hành động, rồi ghi rõ tên công cụ AI cùng phần chỉnh sửa vào dòng `Nguồn:` trước khi ban hành.
- Nhịp rà quy tắc và ngưỡng: Steward dữ liệu rà soát xu hướng vi phạm và hiệu chỉnh ngưỡng hằng tháng (hoặc ngay sau mỗi sự cố Mức 1/2 để tránh cảnh báo giả); Owner nghiệp vụ của từng CDE cùng Chủ tịch Hội đồng dữ liệu rà soát tổng thể bộ quy tắc, SLA và hợp đồng chất lượng hằng quý.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
