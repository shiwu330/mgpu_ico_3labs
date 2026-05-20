-- Лабораторная работа №3
-- Многотабличные запросы, Тема 19: Система управления заказами продуктов
-- Создание таблицы заказов
CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    quantity INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Добавление данных о заказах
INSERT INTO orders (product_id, quantity)
VALUES
(1, 2),
(2, 1);

-- Базовый многотабличный запрос
SELECT 
    p.name AS товар,
    o.quantity AS количество,
    (p.price * o.quantity) AS итоговая_сумма
FROM products p, orders o
WHERE p.id = o.product_id;

-- Тема 19: Расчет скидки 15% при сумме заказа >10000 (замена триггера из‑за ограничений прав)
SELECT 
    p.name AS товар,
    o.quantity AS количество,
    p.price * o.quantity AS сумма_без_скидки,
    CASE
        WHEN p.price * o.quantity > 10000 THEN (p.price * o.quantity) * 0.85
        ELSE p.price * o.quantity
    END AS сумма_с_скидкой
FROM products p, orders o
WHERE p.id = o.product_id;