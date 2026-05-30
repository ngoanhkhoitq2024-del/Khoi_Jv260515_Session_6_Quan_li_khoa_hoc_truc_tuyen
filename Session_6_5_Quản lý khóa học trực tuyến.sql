CREATE TABLE Course (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(50),
    price NUMERIC(10, 2),
    duration INT
);
-- 1. Thêm ít nhất 6 khóa học vào bảng
INSERT INTO Course (title, instructor, price, duration)
VALUES
    ('SQL Cơ bản', 'Nguyen Van A', 800000, 25),
    ('SQL Nâng cao', 'Tran Thi B', 1500000, 40),
    ('Python cho người mới', 'Le Hoang C', 1200000, 35),
    ('Phân tích dữ liệu với R', 'Pham Thi D', 2000000, 50),
    ('Demo Khóa học Java', 'Do Minh E', 500000, 20),
    ('Machine Learning', 'Hoang Anh F', 2500000, 60);

-- 2. Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
UPDATE Course
SET price = price*1.5
WHERE duration > 30;
-- 3. Xóa khóa học có tên chứa từ khóa “Demo”
DELETE FROM Course
WHERE title ILIKE '%Demo%';
-- 4. Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
SELECT * FROM Course
WHERE title ILIKE '%SQL%';
-- 5. Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp theo giá giảm dần
SELECT *
FROM Course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;
