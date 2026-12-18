PRAGMA foreign_keys = ON;
INSERT OR IGNORE INTO category (category_id, name, description) VALUES
    (1, 'Верхняя одежда', 'Пальто, тренчи, дублёнки, жакеты'),
    (2, 'Повседневная одежда', 'Костюмы, блузы, трикотаж, брюки'),
    (3, 'Вечерние наряды', 'Коктейльные и вечерние платья, смокинги'),
    (4, 'Обувь', 'Лоферы, туфли, ботильоны, кеды'),
    (5, 'Аксессуары', 'Кожаные сумки, ремни, платки, очки');
INSERT OR IGNORE INTO admin_user (admin_id, full_name, email, role, password_hash) VALUES
    (1, 'Администратор Системы', 'admin@doopdashshop.local', 'super_admin', 'hashed_demo_pass_1'),
    (2, 'Менеджер Заказов', 'manager@doopdashshop.local', 'manager', 'hashed_demo_pass_2');
INSERT OR IGNORE INTO customer (customer_id, full_name, email, phone, shipping_address) VALUES
    (1, 'Анна Смирнова', 'anna.smirnova@example.com', '+7 (900) 123-45-67', 'г. Москва, ул. Тверская, д. 10, кв. 15');
INSERT OR IGNORE INTO product (
    product_id, created_by, category_id, name, category_name, brand_name,
    description, fabric_composition, price, stock_quantity, color, size
) VALUES
    (1, 1, 1, 'Классическое пальто из кашемира', 'Верхняя одежда', 'Max Mara',
     'Двубортное пальто прямого кроя из лимитированной коллекции.',
     '100% кашемир, подкладка — 100% вискоза',
     185000.00, 7, 'Чёрный', 'M'),
    (2, 1, 3, 'Вечернее платье в пол', 'Вечерние наряды', 'Dior',
     'Элегантное вечернее платье с акцентом на талии.',
     '85% шёлк, 15% эластан',
     240000.00, 4, 'Изумрудный', 'S');
INSERT OR IGNORE INTO product_variant (variant_id, product_id, color, size, stock_quantity, sku) VALUES
    (1, 1, 'Чёрный', 'S', 3, 'MM-COAT-BLK-S'),
    (2, 1, 'Чёрный', 'M', 2, 'MM-COAT-BLK-M'),
    (3, 1, 'Бежевый', 'L', 2, 'MM-COAT-BGE-L'),
    (4, 2, 'Изумрудный', 'S', 2, 'DIOR-DRS-GRN-S'),
    (5, 2, 'Чёрный', 'M', 2, 'DIOR-DRS-BLK-M');
INSERT OR IGNORE INTO product_media (media_id, product_id, media_type, url, sort_order) VALUES
    (1, 1, 'image', 'assets/products/coat_1.jpg', 1),
    (2, 1, 'video', 'assets/products/coat_1_catwalk.mp4', 2),
    (3, 2, 'image', 'assets/products/dress_2.jpg', 1),
    (4, 2, 'fit_review', 'assets/products/dress_2_fit.mp4', 2);
INSERT OR IGNORE INTO orders (
    order_id, customer_id, manager_id, status, delivery_address, total_amount
) VALUES (
    1, 1, 2, 'новый', 'г. Москва, ул. Тверская, д. 10, кв. 15', 185000.00
);
INSERT OR IGNORE INTO order_item (
    order_item_id, order_id, product_id, variant_id, color, size, quantity, unit_price
) VALUES (
    1, 1, 1, 2, 'Чёрный', 'M', 1, 185000.00
);
INSERT OR IGNORE INTO payment (payment_id, order_id, method, status, amount) VALUES
    (1, 1, 'СБП / QR', 'paid', 185000.00);
INSERT OR IGNORE INTO delivery (delivery_id, order_id, carrier, tracking_number, status) VALUES
    (1, 1, 'CDEK Премиум', 'DDS-2026-0001', 'ожидает отправки');
INSERT OR IGNORE INTO review (review_id, customer_id, product_id, moderated_by, rating, comment, is_approved) VALUES
    (1, 1, 1, 1, 5, 'Невероятно мягкий кашемир и идеальная посадка.', 1);
