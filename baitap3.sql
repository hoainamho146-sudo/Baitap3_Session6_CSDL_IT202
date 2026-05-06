-- Ý tưởng xử lý:
-- GROUP BY user_id để gom tất cả booking của từng user
-- COUNT(*) → đếm tổng số đơn
-- Dùng CASE WHEN để lọc trong lúc đếm:
--    + Nếu status = 'CANCELLED' → trả về 1
--    + Ngược lại → trả về 0
-- SUM(...) sẽ cộng lại → ra số đơn bị hủy

SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE 
            WHEN status = 'CANCELLED' THEN 1 
            ELSE 0 
        END) AS cancelled_count
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10                         -- tổng số đơn
    AND SUM(CASE 
                WHEN status = 'CANCELLED' THEN 1 
                ELSE 0 
            END) > 5;                      -- số đơn bị hủy
