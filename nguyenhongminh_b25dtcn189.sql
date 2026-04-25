CREATE TABLE customers (
    id            INT PRIMARY KEY AUTO_INCREMENT,
    full_name     VARCHAR(100) NOT NULL,
    phone         VARCHAR(15)  UNIQUE,
    address       VARCHAR(255),
    customer_type VARCHAR(10)  NOT NULL DEFAULT 'Normal',
    CONSTRAINT chk_customer_type CHECK (customer_type IN ('Normal', 'VIP'))
);

CREATE TABLE products (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100)   NOT NULL,
    category     VARCHAR(50)    NOT NULL,
    price        DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    stock        INT            NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT         NOT NULL,
    order_date  DATE        NOT NULL,
    status      VARCHAR(15) NOT NULL DEFAULT 'completed',
    CONSTRAINT chk_status CHECK (status IN ('completed', 'cancelled')),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    order_id    INT            NOT NULL,
    product_id  INT            NOT NULL,
    quantity    INT            NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(10, 2) NOT NULL CHECK (total_price >= 0),
    CONSTRAINT fk_detail_order   FOREIGN KEY (order_id)   REFERENCES orders(id),
    CONSTRAINT fk_detail_product FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van An',    '0937482615', '12 Le Loi, Ha Noi',        'VIP'),
('Tran Thi Bich',   '0912753840', '34 Tran Phu, Ha Noi',      'VIP'),
('Le Van Cuong',    '0865029173', '56 Ly Thuong Kiet, HCM',   'Normal'),
('Pham Thi Dung',   '0798361024', '78 Nguyen Hue, HCM',       'Normal'),
('Hoang Van Em',    '0346819207', '90 Hai Ba Trung, Da Nang', 'Normal'),
('Nguyen Thi Phuong','0584917362','11 Bach Dang, Da Nang',    'Normal'),
('Bui Van Giang',   '0923048756', '22 Dinh Tien Hoang, HCM',  'Normal');

INSERT INTO products (product_name, category, price, stock) VALUES
('Gao ST25 5kg',        'Thuc pham', 120000,  50),
('Dau an Tuong An 1L',  'Thuc pham',  65000,  30),
('Nuoc mam Phu Quoc',   'Thuc pham',  45000,  40),
('Coca Cola 24 lon',    'Do uong',   180000,  25),
('Pepsi 1.5L',          'Do uong',    25000,  60),
('Tra xanh 0 do 500ml', 'Do uong',    12000, 100),
('Nuoc loc Lavie 20L',  'Do uong',    55000,  20),
('Chao inox 28cm',      'Gia dung',  250000,  15),
('Noi com dien 1.8L',   'Gia dung',  450000,  10),
('Quat dieu hoa',       'Gia dung', 1200000,   0);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2025-04-01', 'completed'),
(2, '2025-04-05', 'completed'),
(3, '2025-04-10', 'completed'),
(4, '2025-04-15', 'cancelled'),
(5, '2025-04-20', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 240000),
(1, 4, 1, 180000),
(1, 6, 3,  36000),
(2, 2, 1,  65000),
(2, 5, 2,  50000),
(2, 8, 1, 250000),
(3, 3, 2,  90000),
(3, 7, 1,  55000),
(4, 9, 1, 450000),
(4, 1, 1, 120000),
(5, 4, 2, 360000),
(5, 6, 5,  60000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;