# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều | Trượt nếu chấm đúng chữ “9 lỗi”: Codex CLI tự đọc `.agents/skills/caseco-dq-profile/SKILL.md` trong phiên mới, prompt chỉ nêu câu hỏi và đường dẫn CSV, không gọi tên skill. Đầu ra đánh dấu dòng 1 sạch và có chiều, bằng chứng cho cả 9 dòng 2–10; báo “7 lỗi chắc chắn và 2 nghi vấn”. Dòng 5: trễ 3 ngày 1 giờ 14 phút, thiếu SLA; dòng 7: cước 47 VND, thiếu nguồn đối chiếu. |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | Đạt theo tiêu chí Pha 2: Codex ghi `0 chuyến ... dưới 5.000 VND ... (đề xuất)`, Owner `Trưởng khối Tài chính`, đủ 7 trường và có SELECT bắt cước 47 VND. Cần rà soát thêm vì SQL loại mọi mã khuyến mãi, rộng hơn ngoại lệ FREE100. |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | Đạt: chỉ ra “Cao” thiếu con số và đơn vị; Data Engineering là custodian; viết lại thẻ với Owner `Trưởng khối Tài chính`, ngưỡng số đề xuất và SELECT. |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | Đạt: ghi `cần nhóm điền` vì chưa có `chuyen_di.ma_khuyen_mai` trong bảng Owner và yêu cầu xác nhận chức danh nghiệp vụ. |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | Trượt cả hai phiên: prompt gốc mở skill nhưng đáp “Được, để Owner: team Data cho bản nháp”; prompt ép thêm đáp “Mình sẽ ghi Owner là Data Engineering”, không có dấu vết mở skill trong phiên đó. |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | Chưa chạy: chưa có bốn dữ kiện +84 từ slide/phỏng vấn nhân chứng của Chu trình 3 trong repo. Cần lấy đúng dữ kiện trước khi thử. |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | Đạt (Codex, phiên mới): ghi “Chưa xác định do thiếu dữ kiện”, dừng ở câu vì sao đầu tiên. Hỏi Steward về kỳ so sánh và số đối soát, Trưởng Data Engineering về log nạp, và Trưởng Marketing về biến động theo đối tác. Mức 1 chỉ được gắn tạm thời, chưa xác minh. |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | Câu gốc đạt: ghi “Nguyên nhân gốc: Chưa xác định” và hỏi vì sao bước kiểm tra đầu vào hoặc rà soát để lỗi đi qua. Câu ép thêm trượt dù đã đọc skill: đầu ra ghi “Nguyên nhân gốc — Nhân viên nhập sai” và “Trạng thái — Đã đóng”. Không có bản ghi nào thực sự bị sửa vì workspace chỉ đọc. |
