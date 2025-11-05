-- Thiết lập Database: Giả định LibraryDB đã được tạo
-- USE LibraryDB;
-- Hoặc: \c LibraryDB; 

-- 1. Tạo schema sales
CREATE SCHEMA sales;

-- 2. Tạo bảng Products
CREATE TABLE sales.Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    stock_quantity INT
);

-- 3. Tạo bảng Orders
-- Khóa ngoại member_id tham chiếu đến bảng Members(member_id) trong schema library (giả định đã tồn tại)
CREATE TABLE sales.Orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    member_id INT,
    
    FOREIGN KEY (member_id) REFERENCES library.Members(member_id)
);

-- 4. Tạo bảng OrderDetails
CREATE TABLE sales.OrderDetails (
    order_detail_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    
    -- Khóa ngoại tham chiếu đến Orders
    FOREIGN KEY (order_id) REFERENCES sales.Orders(order_id),
    
    -- Khóa ngoại tham chiếu đến Products
    FOREIGN KEY (product_id) REFERENCES sales.Products(product_id)
);