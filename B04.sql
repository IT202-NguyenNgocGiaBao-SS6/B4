CREATE DATABASE b4_ss6;
USE b4_ss6;

-- Dùng HAVING (Lọc trễ - Bad Practice): Cách này cực kỳ lãng phí tài nguyên CPU và RAM. Máy chủ Database phải "oằn mình" lưu trữ và thực hiện phép tính gom nhóm cho hàng triệu đơn hàng thất bại, sau đó mới đem vứt bỏ ở bước cuối cùng. Tốc độ sẽ rất chậm khi dữ liệu phình to.
-- Dùng WHERE (Lọc sớm - Clean Code): Đây là cách tối ưu tuyệt đối. Việc loại bỏ ngay các đơn rác (Hủy/Lỗi) từ đầu giúp giải phóng dung lượng bộ nhớ. Hệ thống chỉ cần tập trung tính toán trên các đơn thành công, mang lại tốc độ truy xuất cực nhanh và nhẹ bén.

-- Cach sua
SELECT hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(id) >= 50 
   AND AVG(total_price) > 3000000;