INSERT INTO categories (name, description) VALUES
('Смартфоны', 'Мобильные телефоны'),
('Ноутбуки', 'Портативные компьютеры'),
('Наушники', 'Аудиотехника'),
('Мониторы', 'Дисплеи');

INSERT INTO suppliers (name, country, contact_email) VALUES
('TechSupply', 'Китай', 'sales@techsupply.com'),
('EuroElectro', 'Германия', 'info@euroelectro.de'),
('Asia Gadgets', 'Вьетнам', 'contact@asiagadgets.vn');

INSERT INTO customers (full_name, email, phone, city) VALUES
('Иван Петров', 'ivan@example.com', '+79001234567', 'Москва'),
('Мария Сидорова', 'maria@example.com', '+79007654321', 'Санкт-Петербург'),
('Алексей Кузнецов', 'alexey@example.com', '+79005551122', 'Казань'),
('Ольга Смирнова', 'olga@example.com', '+79003334455', 'Новосибирск'),
('Дмитрий Волков', 'dmitry@example.com', '+79007778899', 'Екатеринбург');

INSERT INTO products (name, category_id, supplier_id, price, stock_qty, sku) VALUES
('iPhone 15', 1, 1, 79999.00, 20, 'SKU-IP15'),
('Samsung Galaxy S24', 1, 1, 69999.00, 15, 'SKU-SGS24'),
('MacBook Air M3', 2, 1, 119999.00, 10, 'SKU-MBA3'),
('Lenovo ThinkPad X1', 2, 2, 149999.00, 8, 'SKU-LTX1'),
('Sony WH-1000XM5', 3, 3, 29999.00, 30, 'SKU-SWH5'),
('AirPods Pro 2', 3, 1, 24999.00, 25, 'SKU-APP2'),
('Dell UltraSharp 27', 4, 2, 39999.00, 12, 'SKU-DU27'),
('LG UltraGear 32', 4, 3, 44999.00, 10, 'SKU-LUG32');

INSERT INTO orders (customer_id, order_date, status, total_amount) VALUES
(1, now() - INTERVAL '80 days', 'delivered', 79999.00),
(1, now() - INTERVAL '60 days', 'delivered', 29999.00),
(2, now() - INTERVAL '45 days', 'delivered', 69999.00),
(3, now() - INTERVAL '30 days', 'shipped', 24999.00),
(4, now() - INTERVAL '20 days', 'paid', 119999.00),
(5, now() - INTERVAL '15 days', 'delivered', 39999.00),
(1, now() - INTERVAL '10 days', 'paid', 44999.00),
(2, now() - INTERVAL '5 days', 'new', 149999.00);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 79999.00),
(2, 5, 1, 29999.00),
(3, 2, 1, 69999.00),
(4, 6, 1, 24999.00),
(5, 3, 1, 119999.00),
(6, 7, 1, 39999.00),
(7, 8, 1, 44999.00),
(8, 4, 1, 149999.00),
(2, 6, 2, 24999.00),
(1, 5, 1, 29999.00);

INSERT INTO payments (order_id, amount, method, paid_at, status) VALUES
(1, 79999.00, 'card', now() - INTERVAL '80 days', 'completed'),
(2, 29999.00, 'card', now() - INTERVAL '60 days', 'completed'),
(3, 69999.00, 'card', now() - INTERVAL '45 days', 'completed'),
(4, 24999.00, 'cash', now() - INTERVAL '30 days', 'completed'),
(5, 119999.00, 'transfer', now() - INTERVAL '20 days', 'completed'),
(6, 39999.00, 'card', now() - INTERVAL '15 days', 'completed'),
(7, 44999.00, 'card', now() - INTERVAL '10 days', 'completed'),
(8, 149999.00, 'card', NULL, 'pending');

INSERT INTO reviews (customer_id, product_id, rating, comment) VALUES
(1, 1, 5, 'Отличный телефон'),
(2, 2, 4, 'Хороший, но дорогой'),
(4, 3, 5, 'Лучший ноутбук'),
(5, 7, 4, 'Нормальный монитор'),
(1, 5, 5, 'Шумоподавление супер');