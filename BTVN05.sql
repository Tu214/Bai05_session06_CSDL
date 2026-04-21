create database session06_sql;
use session06_sql;

CREATE TABLE Rooms (room_id INT, room_name VARCHAR(50));
CREATE TABLE Bookings (id INT, room_id INT);

INSERT INTO Rooms VALUES 
(101, 'Phòng Deluxe'), (102, 'Phòng Tổng Thống');
INSERT INTO Bookings VALUES
(1, 101), (2, NULL); 

/*
1. Bẫy dữ liệu logic: Tại sao NOT IN thất bại trước NULL?
NULL không phải là một giá trị, mà là sự vắng mặt của giá trị.
 Khi bạn dùng NOT IN, Database thực hiện phép so sánh AND giữa tất cả các giá trị trong danh sách.
Giải thích bằng toán học:
Giả sử danh sách ID phòng trong Bookings là {1, 2, NULL}. Phép so sánh room_id NOT IN (1, 2, NULL) sẽ được phân rã thành:
(room_id khác 1) AND (room_id khác 2) AND (room_id khác NULL)
*/

/*
2. Thiết kế giải pháp an toàn
Sử dụng LEFT JOIN kết hợp IS NULL
Đây là cách tiếp cận trực quan và thường có hiệu năng tốt hơn trên các tập dữ liệu lớn.
Ý tưởng: Ta nối bảng Rooms với bảng Bookings. Nếu một phòng chưa từng được đặt,
thì ở phía bảng Bookings sẽ không có dữ liệu tương ứng (toàn bộ cột của Bookings sẽ bị NULL). 
Ta chỉ cần lọc những dòng mà cột nối bị NULL là xong.
*/


-- 3. Thực thi
SELECT 
    r.room_id, 
    r.room_name
FROM 
    Rooms AS r
LEFT JOIN 
    Bookings AS b 
    ON r.room_id = b.room_id
WHERE 
    b.room_id IS NULL;