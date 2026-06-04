CREATE DATABASE IF NOT EXISTS sweetheartlibrary_db;
USE sweetheartlibrary_db;

-- Members table
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Books table
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    total_copies INT DEFAULT 1,
    available_copies INT DEFAULT 1,
    description TEXT
);

-- Borrow records
CREATE TABLE borrow_records (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    status ENUM('borrowed', 'returned', 'overdue') DEFAULT 'borrowed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Sample data: Books
INSERT INTO books (title, author, genre, total_copies, available_copies, description) VALUES
('The Alchemist', 'Paulo Coelho', 'Fiction', 5, 5, 'A philosophical book about following your dreams.'),
('Atomic Habits', 'James Clear', 'Self-Help', 4, 4, 'Tiny changes, remarkable results.'),
('Pride and Prejudice', 'Jane Austen', 'Classic', 3, 3, 'A classic romance novel.'),
('The Silent Patient', 'Alex Michaelides', 'Thriller', 6, 6, 'A psychological thriller.'),
('Educated', 'Tara Westover', 'Memoir', 2, 2, 'A memoir about education and self-discovery.');

-- Sample member (password: password123)
INSERT INTO members (first_name, last_name, email, phone, password) VALUES
('Jeff', 'Liew', 'jeff@example.com', '012-3456789', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'); -- password: password123 (bcrypt)