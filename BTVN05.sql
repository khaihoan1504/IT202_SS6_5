/* 1. Bẫy dữ liệu logic: Bất kỳ phép so sánh nào với NULL
đều trả về kết quả là UNKNOW. Theo quy tắc của phép toán AND, nếu một
vế là UNKNOW, kq cuối sùng không bao g là TRUE nên điều kiện
WHERE sẽ loại bỏ toàn bộ các dòng, dẫn đến kết quả rỗng

2. Thiết kế giải pháp 
Cách 1: Sd NOT EXISTS
Cách 2: Sd LEFT JOIN và lọc IS NULL

3. Thực thi */

SELECT r.room_id, r.room_name 
FROM Rooms r
LEFT JOIN Bookings b ON r.room_id = b.room_id
WHERE b.room_id IS NULL;
