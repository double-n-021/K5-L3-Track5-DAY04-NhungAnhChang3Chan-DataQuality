-- Quy tắc chất lượng chạy được · CaseCo · Nhóm NhungAnhChang3Chan
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat
--
-- Quy ước (handout 10):
--   * Mỗi quy tắc mở đầu bằng MỘT dòng tiêu đề:  -- DQ-R01 | Chiều | bang.cot
--     Chiều là một trong: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ (và "Hợp lý" nếu cần).
--     Mã và chiều phải trùng thẻ trong quy-tac-cde.md.
--   * Sau tiêu đề là đúng MỘT câu SELECT (hoặc WITH ... SELECT) trả về MỘT số: số dòng vi phạm.
--   * Bảng có sẵn: chuyen_di, thanh_toan (tên cột như file CSV, ô trống là NULL).
--     gia_cuoc_vnd và so_tien là số nguyên; thời điểm là chữ 'YYYY-MM-DD HH:MM'.
--   * :ngay_trich là thời điểm trích dữ liệu ('2026-11-30 06:00'), dùng cho chiều Kịp thời.
--   * Chỉ đọc. Câu INSERT, UPDATE, DELETE, CREATE bị chặn.
--   * Quy tắc phải bắt LOẠI lỗi, không bắt từng mã chuyến.

-- Ví dụ (đã tắt, không được chấm; chữ "VD" đứng trước nên labkit bỏ qua):
-- VD DQ-R00 | Đầy đủ | thanh_toan.chuyen_id
-- SELECT COUNT(*) FROM thanh_toan WHERE chuyen_id IS NULL OR TRIM(chuyen_id) = '';

-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (gia_cuoc_vnd IS NULL OR TRIM(gia_cuoc_vnd) = '');

-- DQ-R02 | Chính xác | chuyen_di.gia_cuoc_vnd
-- Ngưỡng sàng lọc đề xuất; cước 0 với FREE100 là ngoại lệ hợp lệ.
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND gia_cuoc_vnd IS NOT NULL
  AND TRIM(gia_cuoc_vnd) <> ''
  AND gia_cuoc_vnd < 5000
  AND NOT (gia_cuoc_vnd = 0 AND COALESCE(ma_khuyen_mai, '') = 'FREE100');

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
-- Trạng thái phải nằm trong tập đóng ('hoan_thanh', 'huy').
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai IS NULL
   OR trang_thai NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
-- Chuyến hoàn thành không được có giờ kết thúc trước giờ đặt, và chuyến hủy không được có thanh toán thành công.
SELECT COUNT(*)
FROM chuyen_di AS c
WHERE (
    c.dat_luc IS NOT NULL
    AND c.ket_thuc_luc IS NOT NULL
    AND datetime(c.ket_thuc_luc) < datetime(c.dat_luc)
)
OR (
    c.trang_thai = 'huy'
    AND EXISTS (
        SELECT 1
        FROM thanh_toan AS t
        WHERE t.chuyen_id = c.chuyen_id
          AND t.trang_thai = 'thanh_cong'
    )
);

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');

-- DQ-R06 | Duy nhất | chuyen_di.tai_xe_id
-- Bắt mã phụ hoặc sai mẫu, không đếm tài xế có nhiều chuyến là trùng.
SELECT COUNT(*)
FROM chuyen_di
WHERE tai_xe_id IS NOT NULL
  AND TRIM(tai_xe_id) <> ''
  AND tai_xe_id NOT GLOB 'TX[0-9][0-9][0-9][0-9]';

-- DQ-R07 | Hợp lệ | chuyen_di.kenh
-- Kênh phải nằm trong tập đóng ('ung_dung', 'doi_tac', 'doanh_nghiep').
SELECT COUNT(*)
FROM chuyen_di
WHERE kenh IS NULL
   OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R08 | Chính xác | thanh_toan.so_tien
-- Giao dịch thanh_cong không được âm, không được nhỏ hơn 5.000 VND (trừ chuyến giá 0 có mã khuyến mãi hợp lệ).
SELECT COUNT(*)
FROM thanh_toan AS t
LEFT JOIN chuyen_di AS c
       ON c.chuyen_id = t.chuyen_id
WHERE t.trang_thai = 'thanh_cong'
  AND (
      t.so_tien IS NULL
      OR t.so_tien < 0
      OR (t.so_tien = 0 AND (c.ma_khuyen_mai IS NULL OR TRIM(c.ma_khuyen_mai) = ''))
      OR (t.so_tien > 0 AND t.so_tien < 5000)
  );

-- DQ-R09 | Nhất quán | thanh_toan.so_tien
-- Đối chiếu liên bảng: giao dịch thanh_cong (VND) phải khớp chuyến tồn tại và không lệch gia_cuoc_vnd quá 1.000 VND.
SELECT COUNT(*)
FROM thanh_toan AS t
LEFT JOIN chuyen_di AS c
       ON c.chuyen_id = t.chuyen_id
WHERE t.trang_thai = 'thanh_cong'
  AND (
      c.chuyen_id IS NULL
      OR (
          t.don_vi = 'VND'
          AND c.gia_cuoc_vnd IS NOT NULL
          AND c.gia_cuoc_vnd >= 5000
          AND t.so_tien IS NOT NULL
          AND ABS(t.so_tien - c.gia_cuoc_vnd) > 1000
      )
  );

-- DQ-R10 | Hợp lệ | thanh_toan.don_vi
-- Đơn vị tiền tệ phải bằng 'VND'.
SELECT COUNT(*)
FROM thanh_toan
WHERE don_vi IS NULL
   OR don_vi <> 'VND';

-- DQ-R11 | Kịp thời | chuyen_di.ghi_nhan_luc
-- Độ trễ vào kho quá 2 giờ hoặc mốc thời gian vượt quá thời điểm trích :ngay_trich.
SELECT COUNT(*)
FROM chuyen_di
WHERE (
    ghi_nhan_luc IS NOT NULL
    AND COALESCE(ket_thuc_luc, dat_luc) IS NOT NULL
    AND (julianday(ghi_nhan_luc) - julianday(COALESCE(ket_thuc_luc, dat_luc))) > (2.0 / 24.0)
)
OR (ket_thuc_luc IS NOT NULL AND datetime(ket_thuc_luc) > datetime(:ngay_trich))
OR (ghi_nhan_luc IS NOT NULL AND datetime(ghi_nhan_luc) > datetime(:ngay_trich));

-- DQ-R12 | Duy nhất | chuyen_di.chuyen_id
-- Số dòng thừa bị trùng mã chuyen_id.
SELECT COALESCE(SUM(n - 1), 0)
FROM (
    SELECT COUNT(*) AS n
    FROM chuyen_di
    GROUP BY chuyen_id
    HAVING COUNT(*) > 1
);
