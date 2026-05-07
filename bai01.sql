-- 1. PHÂN TÍCH: BẢN CHẤT TOÁN HỌC CỦA TOÁN TỬ "=" TRONG SUBQUERY
-- Toán tử "=" trong toán học và SQL là toán tử so sánh đơn trị (scalar comparison). 
-- Nó yêu cầu vế phải chỉ được phép là một giá trị duy nhất (Single value).
-- Tại sao sập hệ thống: 
-- Khi ông A chỉ có 1 khóa học, Subquery trả về 1 con số (ví dụ: 500.000). Câu lệnh chạy đúng vì: price = 500.000.
-- Khi ông A mở thêm khóa học với giá khác nhau, Subquery trả về một tập hợp (ví dụ: 500.000, 700.000).
-- Lúc này, phép toán trở thành: price = (500.000, 700.000). 
-- Database không thể so sánh một giá trị đơn lẻ với một "danh sách" bằng toán tử "=" nên văng lỗi "Subquery returns more than 1 row".


-- 2. THỰC THI: CÂU LỆNH SQL VÁ LỖI (SỬ DỤNG TOÁN TỬ TẬP HỢP)

-- Chọn thông tin khóa học cần tìm
SELECT 
    title, 
    price
FROM Courses
-- GIẢI PHÁP: Thay thế toán tử "=" bằng toán tử "IN"
-- Toán tử IN cho phép so sánh một giá trị với một tập hợp (danh sách) các giá trị.
-- Dù ông A có 1 hay 100 mức giá khác nhau, hệ thống vẫn sẽ quét xem giá của các khóa học khác 
-- có nằm trong danh sách mức giá của ông A hay không.
WHERE price IN (
    SELECT DISTINCT price 
    FROM Courses 
    WHERE instructor_id = 5
);

-- Giải thích thêm: 
-- Việc dùng "DISTINCT" trong Subquery giúp loại bỏ các mức giá trùng lặp của ông A, 
-- làm gọn danh sách đầu vào cho toán tử IN, giúp câu lệnh chạy nhanh và tối ưu hơn.