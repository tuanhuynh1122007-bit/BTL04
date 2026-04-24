CREATE DATABASE IF NOT EXISTS ShopManager;
USE ShopManager;

CREATE TABLE Categories(
 category_id INT AUTO_INCREMENT PRIMARY KEY,
 category_name VARCHAR(128) UNIQUE NOT NULL
);

CREATE TABLE Products(
 product_id INT AUTO_INCREMENT PRIMARY KEY,
 product_name VARCHAR(128) UNIQUE NOT NULL,
 price DECIMAL (10,2) NOT NULL,
 stock INT CHECK(stock >=0) NOT NULL,
 category_id INT,
 CONSTRAINT FOREIGN KEY (category_id) REFERENCES Categories(category_id)
 );

INSERT INTO categories(category_name)
VALUES ('Điển tử'),('thời trang');
 
 INSERT INTO Products (product_name,price,stock,category_id)
 VALUES ('iPhone 15' ,  25000000 , 10 , 1), ('Samsung S23' ,20000000 , 5 , 1),
        ('Áo sơ mi nam' , 500000 ,50 , 2), ('Giày thể thao ',1200000, 20 , 2);
        
UPDATE Products
SET price = 26000000 
WHERE product_name = 'iPhone 15';

UPDATE Products
SET stock = stock + 10 
WHERE product_name = ('Điện tử');

DELETE FROM products WHERE product_id = 4;
DELETE FROM  Products WHERE price < 1000000;

SELECT * FROM products;
SELECT * FROM products
WHERE stock > 15;
SELECT * FROM products
WHERE price between 1000000 and 25000000;
SELECT * FROM products
WHERE product_name <> 'iPhone 15' and  stock > 0;
SELECT * FROM products
WHERE category_id <> 1 and price > 500000;



