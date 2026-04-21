SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL; 

-- nối JOIN 2 bảng lại những bảng không có phòng sẽ có giá trị NULL lọc ra nhưngx dòng đó 
-- Lấy toàn bộ room dù có booking hay không 
-- nếu có booking → b.room_id có giá trị
-- nếu KHÔNG có booking → b.room_id = NULL