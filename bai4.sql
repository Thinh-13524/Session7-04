-- NOT IN (1, 2, NULL) bị đánh giá là UNKNOWN vì NULL nghĩa là không xác định
-- Trong SQL, nếu tập NOT IN chứa NULL, điều kiện so sánh không thể kết luận TRUE, nên các dòng bị loại bỏ
-- Để tránh lỗi này, cần lọc NULL ngay trong subquery hoặc dùng NOT EXISTS an toàn hơn

SELECT *
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);