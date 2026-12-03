# Mức trưởng thành governance của CaseCo · Nhóm NhungAnhChang3Chan

> Chép điểm nhóm đã chấm ở Ngày 2 rồi cập nhật dòng **Chất lượng dữ liệu** theo [handout 10](../../docs/handouts/10-lineage-va-quy-tac-sql.md). Điểm 1–5. Mọi điểm từ 2 trở lên phải có bằng chứng là **đường dẫn tới một file trong repo** ("cho tôi xem"). Ngày 4 kiểm bằng chứng của dòng Chất lượng dữ liệu trong repo này (mốc --ngay-5); các dòng khác ghi đường dẫn ở repo Ngày 2 hoặc Ngày 3.

| Chiều | Điểm (1–5) | Bằng chứng (đường dẫn file) | Bước tiếp theo |
|---|---|---|---|
| Vai trò | 3 | repo Ngày 2: `capstone/van-hanh/ban-do-vai-tro.md`, `capstone/van-hanh/raci.md` | Rà soát lại RACI khi mở rộng thêm mảng chất lượng dữ liệu và bảo vệ dữ liệu cá nhân. |
| Cơ quan và quyết định | 3 | repo Ngày 2: `capstone/van-hanh/so-do-governance.md`, `capstone/quyet-dinh/0002.md`, `capstone/quyet-dinh/0003.md` | Duy trì nhịp họp Hội đồng dữ liệu 2 tuần/lần và ghi nhận mọi thay đổi định nghĩa/hợp đồng vào sổ quyết định. |
| Chính sách và tiêu chuẩn | 2 | repo Ngày 2: `capstone/van-hanh/so-do-governance.md`; repo Ngày 3: `capstone/catalog/hop-dong-chuyen-di.md` | Bổ sung các tiêu chuẩn bảo vệ dữ liệu cá nhân và vòng đời lưu giữ ở Ngày 6 và Ngày 8. |
| Metadata và glossary | 3 | repo Ngày 3: `capstone/catalog/README.md`, `capstone/thuat-ngu.md`, `capstone/catalog/lineage-doanh-thu-theo-kenh.md`, `capstone/catalog/lineage-tu-dong.md` | Duy trì độ phủ catalog và đồng bộ thuật ngữ mới phát sinh từ các quy tắc chất lượng Ngày 4. |
| Chất lượng dữ liệu | 3 | `capstone/chat-luong/quy-tac-cde.md`, `capstone/chat-luong/dq_rules.sql`, `capstone/chat-luong/sla.csv`, `capstone/chat-luong/lineage-cot.md`, `capstone/chat-luong/hop-dong-chat-luong.md`, `ngay-04/nhat-ky-su-co.md` | Hoàn tất chạy đối soát hằng ngày tự động trên cả tuần ẩn và theo dõi số sự cố theo tháng giảm dần để nâng từ mức 3 lên mức 4–5. |
| Bảo vệ dữ liệu cá nhân | 1 | Đã gắn nhãn cột Dữ liệu cá nhân ở Ngày 3, chưa có quy trình phân loại và kiểm soát truy cập toàn diện (sẽ xây ở Ngày 5–6) | Thiết lập phân loại dữ liệu, kiểm soát truy cập theo mục đích và quy trình tuân thủ ở Ngày 5–6. |

Chiều nhóm muốn nâng trước khi hết khóa, và vì sao: Nhóm ưu tiên nâng chiều **Chất lượng dữ liệu** từ mức 3 lên mức 4–5 và chiều **Bảo vệ dữ liệu cá nhân** từ mức 1 lên mức 3, vì dữ liệu tuần 48 cho thấy lỗi đổi đơn vị `nghin_VND` hay sai chuỗi `trang_thai` dễ vượt qua kiểm tra schema để làm sai doanh thu lẫn điểm thưởng tài xế nếu thiếu cổng kiểm tự động, lineage cấp cột và hợp đồng ràng buộc nguồn.
