CREATE DATABASE ex1;
USE ex1;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,

    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyen Nhat Anh', 1955, 'Vietnam'),
('Agatha Christie', 1890, 'UK'),
('Dale Carnegie', 1888, 'USA');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mat Biec', 'Van hoc', 1, 50000, 1990),
('Toi thay hoa vang tren co xanh', 'Van hoc', 1, 60000, 2010),
('Dieu ky dieu cua tiem tap hoa Namiya', 'Van hoc', 1, 70000, 2012),

('Murder on the Orient Express', 'Trinh tham', 2, 120000, 1934),
('And Then There Were None', 'Trinh tham', 2, 110000, 1939),

('Dac nhan tam', 'Ky nang', 3, 90000, 1936),
('How to Win Friends', 'Ky nang', 3, 95000, 1936),
('Public Speaking', 'Ky nang', 3, 80000, 1915);

INSERT INTO customers (full_name, email, phone) VALUES
('Tran Van A', 'a@gmail.com', '0123456789'),
('Le Thi B', 'b@gmail.com', '0123456788'),
('Nguyen Van C', 'c@gmail.com', '0123456787'),
('Pham Thi D', 'd@gmail.com', '0123456786'),
('Hoang Van E', 'e@gmail.com', '0123456785');