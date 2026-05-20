-- Лабораторная работа №3
-- Создание таблицы заказов и объединённый запрос по товарам и заказам
CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    quantity INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO orders (product_id, quantity)
VALUES
(1, 2),
(2, 1);

SELECT 
    p.name AS товар,
    o.quantity AS количество,
    (p.price * o.quantity) AS итоговая_сумма
FROM products p, orders o
WHERE p.id = o.product_id;