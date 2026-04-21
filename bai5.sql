SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b ON r.room_id = b.room_id
WHERE b.room_id IS NULL;

/* Giải thích :  Trong SQL, nếu tập NOT IN chứa NULL, phép so sánh trở thành UNKNOWN:
 Mà A != NULL = UNKNOWN
 TRUE AND TRUE AND UNKNOWN = UNKNOWN → bị loại
 Kết quả: toàn bộ query trả về 0 dòng
 */