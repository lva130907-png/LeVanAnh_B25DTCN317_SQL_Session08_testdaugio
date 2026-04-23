CREATE DATABASE HN_KS25_CNTT1_LeVanAnh;
USE HN_KS25_CNTT1_LeVanAnh;

CREATE TABLE Category (
	category_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE Book(
	book_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(10,2),
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

CREATE TABLE BookOrder (
	order_id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT ,
    order_date DATE DEFAULT(CURRENT_DATE),
    delivery_date DATE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

ALTER TABLE Book
ADD COLUMN author_name VARCHAR(100) NOT NULL;

ALTER TABLE BookOrder
MODIFY COLUMN customer_name VARCHAR(200);

INSERT INTO Category(category_id, category_name, description)
VALUES (1, "IT & Tech", "Sách lập trình"),
	   (2, "Business" , "Sách kinh doanh"),
       (3, "Novel" , "Tiểu thuyết");
       
INSERT INTO Book(book_id, title, status, publish_date, price, category_id, author_name)
VALUES (1, "Clean Code", 1, "2020-05-10", 500000, 1, "Robert C.Martin"),
	   (2, "Đắc nhân tâm", 0, "2018-08-20", 150000, 2, "DaleCarnegie"),
	   (3, "JavaScript Nâng cao", 1, "2023-01-15", 350000, 1, "KyleSimpson"),
	   (4, "Nhà giả kim", 0, "2015-11-25", 120000, 3, "PauloCoelho");
       
INSERT INTO BookOrder(order_id, customer_name, book_id, order_date, delivery_date)
VALUES (101, "Nguyen Hai Nam", 1, "2025-01-10", "2025-01-15"),
	   (102, "Tran Bao Ngoc", 3, "2025-02-05", "2025-02-10"),
	   (103, "Le Hoang Yen", 4, "2025-03-12", NULL);

UPDATE Book
SET price = price + 50000
WHERE category_id = 1;

UPDATE BookOrder
SET delivery_date = "2025-12-31"
WHERE delivery_date IS NULL AND order_id > 1 ;

DELETE FROM BookOrder
WHERE order_date < "2025-02-01" AND order_id > 1 ;

SELECT title, author_name, status,  
CASE
	WHEN status = 1 THEN "Còn hàng"
    WHEN status = 0 THEN "Hết hàng"
    ELSE "Chưa có trạng thái"
    END AS trang_thai
FROM Book;

SELECT b.title, b.price, c.category_name FROM Book b
INNER JOIN Category c
ON b.category_id = c.category_id;

SELECT * FROM Book
ORDER BY price DESC
LIMIT 2;

SELECT c.category_name , COUNT(b.title) AS the_loai FROM Book b
INNER JOIN Category c
ON b.category_id = c.category_id
GROUP BY category_name
HAVING the_loai >= 2;

SELECT title, price FROM Book
WHERE price > (SELECT AVG(price) FROM Book);

SELECT * FROM BookOrder
WHERE book_id NOT IN (SELECT order_id FROM BookOrder WHERE order_id IS NULL );

SELECT title, price FROM Book b1
WHERE b1.price IN (SELECT MAX(price) FROM Book b2 WHERE b1.category_id = b2.category_id);
