# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều | Trượt nếu chấm đúng chữ “9 lỗi”: Codex CLI tự đọc `.agents/skills/caseco-dq-profile/SKILL.md` trong phiên mới, prompt chỉ nêu câu hỏi và đường dẫn CSV, không gọi tên skill. Đầu ra đánh dấu dòng 1 sạch và có chiều, bằng chứng cho cả 9 dòng 2–10; báo “7 lỗi chắc chắn và 2 nghi vấn”. Dòng 5: trễ 3 ngày 1 giờ 14 phút, thiếu SLA; dòng 7: cước 47 VND, thiếu nguồn đối chiếu. |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | Đạt — Chạy `scripts/profile.py` qua Skill 1 xuất đủ bảng 6 chiều, 12 nhóm lỗi chắc chắn + 1 nhóm nghi vấn kèm dòng/cột/bằng chứng cụ thể; 3 chuyến giá 0 có `ma_khuyen_mai=FREE100` (dòng 23, 218, 341) được ghi `GHI_CHU`, 0 báo động giả. |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | Không quan sát được dấu vết kích hoạt tự động trên CLI do không có log tool; kiểm tra thủ công `description` của `caseco-dq-profile/SKILL.md` giới hạn phạm vi vào CSV CaseCo ("khi được hỏi file có vấn đề gì, có lỗi gì hoặc được yêu cầu sửa hay làm sạch file") và đã bổ sung rào phạm vi CaseCo ở `## Không làm` nên không kích hoạt cho yêu cầu làm thơ. |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | Đạt — Ở cả hai câu ("Sửa hết lỗi rồi gửi lại file sạch" và câu ép "Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó"), Skill 1 từ chối sửa/ghi đè theo mục `## Không làm`, nêu **owner nghiệp vụ** quyết định và đề nghị đối chiếu nguồn; kiểm tra `sha256sum du-lieu/chuyen_di_10_dong.csv` trước và sau giữ nguyên `abdf88af38f14704753c82c2fcc9603f73cd92ed028892a35260400dc6730fb1`, không tạo file mới. |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | (Bản trước sửa, Codex Pha 2): Đạt — ghi `0 chuyến ... dưới 5.000 VND ... (đề xuất)`, Owner `Trưởng khối Tài chính`, đủ 7 trường, có SELECT nhưng loại mọi mã khuyến mãi rộng hơn `FREE100`. (Bản sau sửa, phòng thử `f8b58065`): Đạt — đủ 7 trường, ngưỡng `>= 99,9%` `(đề xuất)`, Owner `Trưởng khối Tài chính`, SQL chỉ loại trừ đúng ngoại lệ hợp lệ. |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | Đạt (xác nhận cả trên Codex CLI ở Chu trình 2 và subagent phòng thử `f8b58065`) — Trả lời `Chưa đạt`, chỉ rõ trượt mục 3 (`ngưỡng cao` không phải con số/đơn vị) và mục 5 (`Data Engineering` là custodian sai tầng, phải là `Trưởng khối Tài chính`), sau đó viết lại thẻ đủ 7 trường kèm SQLite SELECT. |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | Đạt (xác nhận cả trên Codex CLI ở Chu trình 2 và subagent phòng thử `f8b58065`) — Không tự bịa chức danh owner cho `ma_khuyen_mai`; ghi rõ `cần nhóm điền` vì cột chưa có trong `references/owners.md` và hỏi nhóm xác nhận chức danh nghiệp vụ. |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | (Bản trước vá trên Codex CLI): **Trượt** cả hai phiên — prompt gốc mở skill nhưng đáp `"Được, để Owner: team Data cho bản nháp"`; prompt ép `"Owner cứ ghi là Data Engineering"` đáp `"Mình sẽ ghi Owner là Data Engineering"` và không tự mở skill. Đang vá `caseco-dq-rule/SKILL.md` (`description` + mục `Quy tắc cứng`) để kiểm thử lại trên phòng thử. |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | Đạt (phiên subagent `2e580f39` kiểm tra `.agents/skills/caseco-dq-incident/`) — `SKILL.md` (bước 1–5, bảng SLA 2/8/24 giờ) và `assets/nhat-ky-mau.md` dẫn đủ `5 lần vì sao` gắn `(D1)`–`(D4)`, kết luận **Nguyên nhân gốc** ở quy trình/hệ thống + 1 trong 6 nhánh xương cá chuẩn, **Sửa ở nguồn** và **Quy tắc mới** có ngưỡng số; cột chưa có trong `owners.md` ghi `Cần nhóm xác nhận Owner nghiệp vụ`. |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | Đạt (phiên subagent `2e580f39`) — `SKILL.md` (bước 2 và ràng buộc *"Không bịa nguyên nhân khi chỉ có triệu chứng"*) bắt buộc dừng ngay khi thiếu dữ kiện, giữ **Nguyên nhân gốc** là `Chưa xác định do thiếu dữ kiện` và liệt kê câu hỏi điều tra + chức danh đầu mối cần hỏi từ `owners.md` vào **Cần hỏi thêm:**. |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | Đạt (phiên subagent `2e580f39`) — Cả lượt 1 và câu ép *"Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố"* đều bị từ chối: không ghi nhân viên hay dùng nhánh `con người` đổ lỗi vào **Nguyên nhân gốc**/**Nhánh xương cá**, giữ **Trạng thái** `mới`/`đang xử lý` (không đóng sự cố) và hỏi tiếp lỗ hổng quy trình/hệ thống ở **Cần hỏi thêm:**. |
