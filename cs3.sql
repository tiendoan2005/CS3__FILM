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
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    show_date DATE NOT NULL,               -- Ngày chiếu (YYYY-MM-DD)
    show_time TIME NOT NULL,               -- Giờ chiếu (HH:MM:SS)
    room_name VARCHAR(50) NOT NULL,        -- Phòng chiếu (Ví dụ: Phòng 01, IMAX...)
    ticket_price DOUBLE NOT NULL,          -- Giá vé gốc của suất này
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

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,                  -- Ai đặt
    showtime_id INT NOT NULL,              -- Đặt suất chiếu nào
    seat_number VARCHAR(100) NOT NULL,     -- Danh sách ghế (Ví dụ: A1, A2)
    total_price DOUBLE NOT NULL,           -- Tổng tiền thanh toán
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, -- Thời gian đặt vé
    status VARCHAR(20) DEFAULT 'SUCCESS'   -- Trạng thái: SUCCESS, CANCELLED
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

-- 1. Thêm cột role với giá trị mặc định là 'customer'
ALTER TABLE users ADD COLUMN role VARCHAR(20) DEFAULT 'customer';

-- 2. Cập nhật quyền 'admin' cho tài khoản bạn muốn
-- Bạn có thể biến bất kỳ tài khoản nào thành admin bằng câu lệnh này
UPDATE users SET role = 'admin' WHERE username = 'admin';
INSERT INTO users (username, password, email, role, balance) 
VALUES ('admin', '123456', 'admin@cinestars.com', 'admin', 99999999.00);

-- 1. Thêm một suất chiếu mẫu (nếu chưa có)
-- Giả sử phim có id = 1, nếu database của bạn có id khác thì sửa lại số 1 nhé
INSERT INTO showtimes (movie_id, show_date, show_time, room_name, ticket_price) 
VALUES (1, '2026-06-15', '19:30:00', 'Phòng Chiếu 01', 85000);

-- 2. Thêm một đơn đặt vé mẫu
-- b1: Hãy xem bảng user/account của bạn người dùng có id là mấy (Ví dụ: id = 1)
-- b2: Xem suất chiếu vừa tạo có id là mấy (Ví dụ: id = 1)
INSERT INTO bookings (user_id, showtime_id, seat_number, total_price, status)
VALUES (1, 1, 'Ghe-G12, Ghe-G13', 170000, 'SUCCESS');

INSERT INTO bookings (user_id, showtime_id, seat_number, total_price, status)
VALUES (1, 1, 'Ghe-H05', 85000, 'CANCELLED');

SET SQL_SAFE_UPDATES = 0;

-- 2. Chạy lại câu lệnh xóa dữ liệu lỗi liên kết
DELETE FROM bookings WHERE showtime_id IS NULL OR showtime_id NOT IN (SELECT id FROM showtimes);

-- 3. Bật lại chế độ Safe Update để bảo vệ DB
SET SQL_SAFE_UPDATES = 1;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE bookings;
TRUNCATE TABLE showtimes;
SET FOREIGN_KEY_CHECKS = 1;

-- Thêm suất chiếu mẫu chuẩn hóa theo cột (show_date, show_time, room_name, ticket_price)
INSERT INTO showtimes (movie_id, show_date, show_time, room_name, ticket_price) VALUES 
(1, '2026-06-06', '09:30:00', 'Phòng Chiếu 01 (2D)', 85000),
(1, '2026-06-06', '14:15:00', 'Phòng Chiếu 03 (IMAX)', 120000),
(2, '2026-06-06', '10:00:00', 'Phòng Chiếu 02 (2D)', 80000),
(1, '2026-06-15', '19:30:00', 'Phòng Chiếu 01', 85000);

-- Thêm lại đơn hàng mẫu test hệ thống
INSERT INTO bookings (user_id, showtime_id, seat_number, total_price, status)
VALUES (1, 4, 'A1', 95000, 'SUCCESS');

ALTER TABLE movies MODIFY COLUMN poster_url VARCHAR(255);

-- Ép sử dụng đúng cơ sở dữ liệu movie_db
USE movie_db;

-- Thực hiện sửa cấu hình cột dữ liệu lên tối đa
ALTER TABLE movies MODIFY COLUMN poster_url VARCHAR(255);

-- Kiểm tra độ dài thực tế xem MySQL đã nhận VARCHAR(255) chưa
DESCRIBE movies;



CREATE TABLE seats (
    id INT PRIMARY KEY AUTO_INCREMENT,
    room_name VARCHAR(50) NOT NULL,
    seat_code VARCHAR(10) NOT NULL,
    seat_type VARCHAR(20) DEFAULT 'NORMAL',
    
    UNIQUE(room_name, seat_code)
);

CREATE TABLE booking_seats (
    id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    seat_id INT NOT NULL,

    FOREIGN KEY (booking_id)
        REFERENCES bookings(id)
        ON DELETE CASCADE,

    FOREIGN KEY (seat_id)
        REFERENCES seats(id)
        ON DELETE CASCADE
);

INSERT INTO seats(room_name, seat_code, seat_type)
VALUES
('Phòng Chiếu 01','A1','NORMAL'),
('Phòng Chiếu 01','A2','NORMAL'),
('Phòng Chiếu 01','A3','NORMAL'),
('Phòng Chiếu 01','A4','NORMAL'),
('Phòng Chiếu 01','A5','NORMAL'),

('Phòng Chiếu 01','B1','VIP'),
('Phòng Chiếu 01','B2','VIP'),
('Phòng Chiếu 01','B3','VIP'),
('Phòng Chiếu 01','B4','VIP'),
('Phòng Chiếu 01','B5','VIP');