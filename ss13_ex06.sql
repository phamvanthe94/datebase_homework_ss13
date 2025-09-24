-- Tạo dtb
CREATE DATABASE library_management;
USE library_management;

-- tạo bảng books
CREATE TABLE books (
    bookId INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL UNIQUE,
    author VARCHAR(50) NOT NULL,
    publishedYear YEAR NOT NULL,
    category VARCHAR(50) NOT NULL
);

-- tạo bảng readers
CREATE TABLE readers (
    readerId INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    birthDate DATE NOT NULL CHECK (YEAR(birthDate) > 1990),
    address VARCHAR(255),
    phoneNumber VARCHAR(11)
);


-- tạo bảng borrows
CREATE TABLE borrows (
    borrowId INT AUTO_INCREMENT PRIMARY KEY,
    borrowDate DATE NOT NULL ,
    returnDate DATE,
    bookId INT,
    readerId INT,
    FOREIGN KEY (bookId)
        REFERENCES books (bookId),
    FOREIGN KEY (readerId)
        REFERENCES readers (readerId)
);

-- chèn 10 cuốn sách
INSERT INTO books (title, author,publishedYear,category)
VALUE
('A Journey to Java', 'Nguyễn Văn A', 2021, 'Lập trình'),
('Building APIs', 'Trần Thị B', 2020, 'Công nghệ'),
('Algorithms in Depth', 'Lê Văn C', 2019, 'Thuật toán'),
('Basic HTML', 'Phạm Văn D', 2018, 'Web'),
('Beginning with Spring', 'Ngô Thị E', 2022, 'Backend'),
('Bí quyết học SQL', 'Nguyễn Văn F', 2023, 'Cơ sở dữ liệu'),
('Advanced CSS', 'Hoàng Thị G', 2020, 'Frontend'),
('Big Data Essentials', 'Đặng Văn H', 2021, 'Dữ liệu'),
('Artificial Intelligence', 'Lưu Thị I', 2022, 'AI'),
('Android for Beginners', 'Phan Văn J', 2019, 'Di động');

-- cập nhật
UPDATE books 
SET 
    author = 'Nguyễn Văn A'
WHERE
    bookId = 1;

-- truy vấn
SELECT 
    *
FROM
    books
WHERE
    title LIKE 'A%' OR title LIKE 'B%';

-- chèn 10 bản ghi vào readers
INSERT INTO readers (name,birthDate,address,phoneNumber)
VALUE
('Nguyễn Văn An', '1992-04-15', 'Hà Nội', '0912345678'),
('Trần Thị Bình', '1994-07-20', 'Đà Nẵng', '0987654321'),
('Lê Văn Cường', '1998-12-01', 'TP.HCM', '0901122334'),
('Phạm Thị Duyên', '1995-03-10', 'Hải Phòng', '0978999888'),
('Hoàng Văn Em', '2000-06-25', 'Cần Thơ', '0933221100'),
('Đỗ Thị Hoa', '1991-09-30', 'Quảng Ninh', '0966123456'),
('Bùi Văn Khánh', '1998-02-14', 'Nghệ An', '0944332211'),
('Ngô Thị Lan', '1994-11-11', 'Bình Dương', '0911223344'),
('Vũ Văn Mạnh', '2002-01-05', 'Nam Định', '0988111222'),
('Phan Thị Nhung', '1997-08-18', 'Huế', '0922333444');

-- cập nhật genZ
UPDATE readers 
SET 
    name = CONCAT(name, ' genz')
WHERE
    YEAR(birthDate) BETWEEN 1990 AND 2000;

-- truy vấn các thanh niên sau năm 1975
SELECT 
    *
FROM
    readers
WHERE
    YEAR(birthDate) > 1975;
    
-- Chèn 10 bản ghi vào borrows
INSERT INTO books (title, author, publishedYear, category) VALUES
('Java Basics', 'Nguyễn Văn A', 2021, 'Lập trình'),
('SQL Essentials', 'Trần Thị B', 2020, 'Cơ sở dữ liệu');

INSERT INTO readers (name, birthDate, address, phoneNumber) VALUES
('Nguyễn Văn An', '1995-04-15', 'Hà Nội', '0912345678'),
('Trần Thị Bình', '1998-08-20', 'Đà Nẵng', '0987654321');

INSERT INTO borrows (borrowDate, returnDate, bookId, readerId)
VALUE
('2023-09-01', '2023-09-10', 1, 1),
('2023-09-05', NULL, 2, 1),
('2023-09-07', '2023-09-15', 3, 2),
('2023-09-08', NULL, 4, 2),
('2023-09-09', '2023-09-20', 5, 3),
('2023-09-10', NULL, 1, 3),
('2023-09-11', '2023-09-25', 2, 4),
('2023-09-12', NULL, 3, 4),
('2023-09-13', '2023-09-30', 4, 5),
('2023-09-14', NULL, 5, 5);

-- cập nhật 
UPDATE borrows 
SET 
    returnDate = CURRENT_DATE()
WHERE
    borrowId = 2;
    
-- truy vấn
SELECT 
    *
FROM
    borrows
WHERE
    bookId = 2 AND returnDate IS NOT NULL;
 
 -- xóa một thanh niên k có phiếu mượn liên quan
 
 DELETE FROM readers 
WHERE
    readerId = 1
    AND readerId NOT IN (SELECT 
        readerId
    FROM
        borrows);

-- xóa một cuốn sách nếu nó chưa được mượn
DELETE FROM books 
WHERE
    bookId = 1
    AND bookId NOT IN (SELECT 
        bookId
    FROM
        borrows);
        
-- xoá một phiếu mượn khỏi bảng
DELETE FROM borrows 
WHERE
    borrowId = 5;