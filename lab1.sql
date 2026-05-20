-- Лабораторная работа №1
-- Создание таблицы товаров и заполнение данными
CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO products (name, price, category)
VALUES
('Ноутбук', 45000.00, 'Техника'),
('Телефон', 25000.00, 'Техника'),
('Книга', 800.00, 'Книги');