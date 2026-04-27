SET SQL_SAFE_UPDATES = 0;
DROP DATABASE IF EXISTS BookWormDB;
CREATE DATABASE BookWormDB;
USE BookWormDB;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    nationality VARCHAR(50)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    author_id INT,
    price DECIMAL(10, 2) NOT NULL DEFAULT 0,
    publish_year INT,
    CONSTRAINT chk_price CHECK (price >= 0),
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Arthur Conan Doyle', 1859, 'Anh Quốc'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 85000, 2008),
('Mắt biếc', 'Văn học', 1, 110000, 1990),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 125000, 2010),
('Sherlock Holmes: Chiếc nhẫn tình cờ', 'Trinh thám', 2, 95000, 1887),
('Sherlock Holmes: Những cuộc phiêu lưu', 'Trinh thám', 2, 150000, 1892),
('Đắc nhân tâm', 'Kỹ năng', 3, 76000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 82000, 1944),
('Sống hạnh phúc', 'Kỹ năng', 3, 65000, 1948);

INSERT INTO customers (full_name, email, phone) VALUES
('Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678'),
('Trần Thị Bình', 'binh.tran@yahoo.com', '0987654321'),
('Lê Văn Cường', 'cuong.le@outlook.com', '0905111222'),
('Phạm Minh Đức', 'duc.pham@gmail.com', '0933444555'),
('Hoàng Thanh Em', 'em.hoang@gmail.com', '0944666777');

SELECT * FROM books WHERE category = 'Trinh thám' AND price < 100000;
SELECT * FROM customers WHERE email LIKE '%@gmail.com';
SELECT * FROM books ORDER BY price DESC LIMIT 3;

UPDATE books SET price = price * 0.9 WHERE publish_year < 2020;

INSERT INTO customers (full_name, email, phone) 
VALUES ('Người Nhập Sai', 'an.nguyen@gmail.com', '0123999888')
ON DUPLICATE KEY UPDATE full_name = full_name;

SELECT * FROM books;
SELECT * FROM customers;

SET SQL_SAFE_UPDATES = 1;