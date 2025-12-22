# SQL BASICS
-- Create Databses
CREATE DATABASE myLIBRARY;
create database Myschool;
show databases;

-- Drop (DELETE) Databses
DROP database mylibrary; 
show databases;
--------------------
-- ============================================
-- LIBRARY MANAGEMENT SYSTEM DATABASE
-- Demonstrates: VARCHAR, TEXT, INT, DECIMAL, DATE, DATETIME, 
-- BOOLEAN, ENUM, SET, JSON, FOREIGN KEYS, INDEXES
-- ============================================
CREATE TABLE USERS (
	USER_ID INT PRIMARY KEY auto_increment, # UNIQUE
	FIRST_NAME VARCHAR(50) NOT  NULL,
	LAST_NAME VARCHAR(50) NOT NULL,
	EMAIL VARCHAR(100) UNIQUE NOT NULL,
	PHONE VARCHAR(15),
	DATE_OF_BIRTH DATE,
	MEMBERSHIP_TYPE ENUM ('STUDENT', 'FACULTY', 'STAFF', 'PUBLIC', 'VIP'),
    join_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_last_name (last_name),
    INDEX idx_email (email)
    );

----------- ..................

SHOW TABLES;


-- 2. BOOKS Table (VARCHAR, DECIMAL, TEXT, JSON)
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    isbn VARCHAR(13) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(100) NOT NULL,
    publisher VARCHAR(100),
    publication_year YEAR,
    pages INT,
    price DECIMAL(8,2),  -- Up to 99999.99
    genre VARCHAR(50),
    description TEXT,
    cover_image_url VARCHAR(500),
    metadata JSON,  -- {"language": "English", "edition": "2nd", "weight": "1.2kg"}
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_author (author),
    INDEX idx_isbn (isbn),
    FULLTEXT(title, description) );


-- 3. CATEGORIES Table (Simple lookup)
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) UNIQUE NOT NULL,
    description VARCHAR(255)
);

-- 4. AUTHORS Table (Separate for normalization)
CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    bio TEXT,
    birth_date DATE,
    nationality VARCHAR(50),
    books_written INT DEFAULT 0
);

-- 5. BOOK_AUTHORS (Many-to-Many relationship)
CREATE TABLE book_authors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE
);


-- 6. TRANSACTIONS Table (DATE, TIME, ENUM, DECIMAL)
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    book_id INT NOT NULL,
    transaction_type ENUM('issue', 'return', 'renewal', 'fine') NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    fine_amount DECIMAL(6,2) DEFAULT 0.00,
    status ENUM('active', 'overdue', 'returned', 'renewed') DEFAULT 'active',
    librarian_id INT,
    notes VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    INDEX idx_user_book (user_id, book_id),
    INDEX idx_dates (issue_date, due_date)
);


-- 7. FINES Table (Separate fine tracking)
CREATE TABLE fines (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    transaction_id INT NOT NULL,
    user_id INT NOT NULL,
    amount DECIMAL(6,2) NOT NULL,
    reason VARCHAR(100),
    paid_date DATE,
    paid_amount DECIMAL(6,2) DEFAULT 0.00,
    status ENUM('pending', 'paid', 'waived') DEFAULT 'pending',
    FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


-- 8. RESERVATIONS Table (Future bookings)
CREATE TABLE reservations (
    reservation_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    book_id INT NOT NULL,
    reservation_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('pending', 'confirmed', 'cancelled', 'fulfilled') DEFAULT 'pending',
    priority TINYINT DEFAULT 1,  -- 1=highest
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    INDEX idx_status_date (status, reservation_date)
);


SHOW TABLES;
-- INSERT INTO table_name (col_1, col_2) VALUES
INSERT INTO categories (category_name, description) VALUES 
('Fiction', 'Novels and stories'),
('Science', 'Physics, Chemistry, Biology'),
('Technology', 'Programming, AI, Engineering');

SELECT * FROM categories ;

INSERT INTO authors (full_name, bio, nationality) VALUES 
('Elon Musk', 'Entrepreneur and engineer', 'USA'),
('Richard Feynman', 'Nobel Prize physicist', 'USA');

SELECT * FROM authors;

INSERT INTO users (first_name, last_name, email, phone, date_of_birth, membership_type) VALUES 
('John', 'Doe', 'john@example.com', '1234567890', '1990-05-15', 'student'),
('Jane', 'Smith', 'jane@example.com', '0987654321', '1985-03-22', 'faculty');

INSERT INTO books (book_id, isbn, title, author, publication_year, pages, price, genre) VALUES 
('978-0134685991', 'Clean Code', 'Robert C. Martin', 2008, 464, 45.99, 'Technology'),
('978-0385472579', 'Surely You''re Joking', 'Richard Feynman', 1985, 352, 15.99, 'Science');



-- Retrive data from col
SELECT USER_ID, EMAIL, MEMBERSHIP_TYPE
FROM users;



CREATE TABLE phones 
(
company VARCHAR(50) UNIQUE NOT NULL, 
MODEL VARCHAR(50), 
RAM_gb INT, 
SPEED VARCHAR(50)
);




show databases;
SHOW TABLES;


INSERT INTO phones (company, model, ram_gb, speed) VALUES
('Apple',        'iPhone 15 Pro',         8,  '3.78 GHz'),
('Samsung',      'Galaxy S24 Ultra',      12, '3.39 GHz'),
('Google',       'Pixel 9 Pro',           12, '3.1 GHz'),
('OnePlus',      'OnePlus 12',            16, '3.3 GHz'),
('Xiaomi',       'Xiaomi 14 Pro',         16, '3.2 GHz'),
('Oppo',         'Find X7 Pro',           12, '3.2 GHz'),
('Vivo',         'X100 Pro',              16, '3.25 GHz'),
('Realme',       'GT 6',                  12, '3.19 GHz'),
('Motorola',     'Edge 50 Ultra',         12, '3.0 GHz'),
('Nothing',      'Phone (2a)',            8,  '2.8 GHz');

SELECT * FROM PHONES;
ALTER TABLE phones 
ADD COLUMN price_usd INT;
SELECT * FROM PHONES;

UPDATE phones 
SET price_usd = CASE 
    WHEN company = 'Apple' THEN 1199
    WHEN company = 'Samsung' THEN 1299
    WHEN company = 'OnePlus' THEN 899
	WHEN company = 'Google' THEN 1199
    WHEN company = 'Motorola' THEN 1299
    WHEN company = 'Nothing' THEN 899
	WHEN company = 'Oppo' THEN 899
	WHEN company = 'Realme' THEN 1199
    WHEN company = 'Samsung' THEN 1299
    WHEN company = 'Vivo' THEN 899
    WHEN company = 'Xiaomi' THEN 899
    ELSE 799
END;
SELECT * FROM PHONES;

ALTER TABLE PHONES
ADD COLUMN RATING INT;

SELECT * FROM PHONES;

UPDATE phones SET RATING = 5;
SELECT * FROM PHONES;

UPDATE phones SET RATING = 10
WHERE company = "Oppo";

SELECT * FROM PHONES;

DELETE FROM phones 
WHERE company = "Oppo";  

SELECT * FROM PHONES;
