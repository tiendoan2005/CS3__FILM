-- 1. Tạo Database mới (hoặc xóa cái cũ nếu muốn làm sạch hoàn toàn)
DROP DATABASE IF EXISTS movie_db;
CREATE DATABASE movie_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE movie_db;

-- 2. Bảng Người Dùng (Tương ứng với class User)
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Bảng Phim (Tương ứng với class Movie)
CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    genre VARCHAR(100),
    duration INT, -- Thời lượng phim (phút)
    description TEXT,
    start_date DATE, -- Ánh xạ trực tiếp với LocalDate
    end_date DATE,   -- Ánh xạ trực tiếp với LocalDate
    poster_url VARCHAR(255)
);

-- 4. Bảng Suất Chiếu (Tương ứng với class Showtime)
CREATE TABLE showtimes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    room_name VARCHAR(50) NOT NULL, -- Tên phòng chiếu
    start_time DATETIME NOT NULL,   -- Ánh xạ trực tiếp với LocalDateTime
    price DOUBLE NOT NULL,          -- Giá vé gốc kiểu số thực
    FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE
);

-- 5. Bảng Vé Xem Phim (Tương ứng với class Ticket)
CREATE TABLE tickets (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    movie_id INT NOT NULL,
    show_date DATE NOT NULL,        -- Ngày xem phim (Ánh xạ với java.util.Date)
    booking_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, -- Tự động lưu lúc đặt vé
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE
);


-- Thêm tài khoản mẫu (Mật khẩu ví dụ là text thô, sau này bạn dùng DAO xử lý mã hóa sau)
INSERT INTO users (username, password, email) VALUES 
('nguyenvana', '123456', 'vana@gmail.com'),
('lethib', '123456', 'thib@gmail.com');

-- Thêm phim mẫu kèm link ảnh thật từ Unsplash
INSERT INTO movies (title, genre, duration, description, start_date, end_date, poster_url) VALUES 
('Lật Mặt 7: Một Điều Ước', 'Gia đình, Tâm lý', 138, 'Câu chuyện cảm động về tình mẫu tử của bà Hai và 5 người con.', '2026-06-01', '2026-06-30', 'https://images.unsplash.com/photo-1536440136628-849c177e76a1?q=80&w=500'),
('Doraemon: Bản Giao Hưởng Địa Cầu', 'Hoạt hình, Phiêu lưu', 115, 'Hành trình giải cứu Trái Đất bằng âm nhạc của nhóm bạn Nobita.', '2026-06-05', '2026-06-25', 'https://images.unsplash.com/photo-1509281373149-e957c6296406?q=80&w=500');

-- Thêm suất chiếu mẫu cho các phim
INSERT INTO showtimes (movie_id, room_name, start_time, price) VALUES 
(1, 'Phòng Chiếu 01 (2D)', '2026-06-06 09:30:00', 85000),
(1, 'Phòng Chiếu 03 (IMAX)', '2026-06-06 14:15:00', 120000),
(2, 'Phòng Chiếu 02 (2D)', '2026-06-06 10:00:00', 80000);

-- Thêm vé mẫu đã đặt
INSERT INTO tickets (user_id, movie_id, show_date) VALUES 
(1, 1, '2026-06-06'),
(2, 2, '2026-06-06');

ALTER TABLE users ADD COLUMN balance DECIMAL(15, 2) DEFAULT 500000.00;
-- Cập nhật số tiền 500k cho tất cả tài khoản đang bị trống tiền (NULL)
-- 1. Tắt chế độ Safe Update
SET SQL_SAFE_UPDATES = 0;

-- 2. Chạy lại câu lệnh cập nhật tiền của bạn
UPDATE users SET balance = 500000.00 WHERE balance IS NULL;

-- 3. Bật lại chế độ Safe Update để bảo vệ DB về sau
SET SQL_SAFE_UPDATES = 1;