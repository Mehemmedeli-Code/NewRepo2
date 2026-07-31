CREATE DATABASE SQL2Homework

USE SQL2Homework


CREATE TABLE Categories
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL
);


CREATE TABLE Products
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2),
    Cost DECIMAL(10,2),
    CategoryId INT,

    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryId)
        REFERENCES Categories(Id)
);


CREATE TABLE Colors
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL
);


CREATE TABLE ProductColors
(
    ProductId INT,
    ColorId INT,

    PRIMARY KEY (ProductId, ColorId),

    FOREIGN KEY (ProductId)
        REFERENCES Products(Id),

    FOREIGN KEY (ColorId)
        REFERENCES Colors(Id)
);


INSERT INTO Categories (Name)
VALUES
('Electronics'),
('Clothes'),
('Shoes');


INSERT INTO Products (Name, Price, Cost, CategoryId)
VALUES
('iPhone 15', 1800, 1400, 1),
('MacBook Air', 2500, 2000, 1),
('T-Shirt', 40, 20, 2),
('Nike Air Max', 300, 200, 3);


INSERT INTO Colors (Name)
VALUES
('Black'),
('White'),
('Blue'),
('Red');



INSERT INTO ProductColors (ProductId, ColorId)
VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 2),
(3, 3),
(3, 4),
(4, 1),
(4, 4);


SELECT
    Products.Name,
    Products.Price,
    Products.Cost,
    Categories.Name AS [Category Name],
    Colors.Name AS [Color Name]
FROM Products
JOIN Categories
    ON Products.CategoryId = Categories.Id
JOIN ProductColors
    ON Products.Id = ProductColors.ProductId
JOIN Colors
    ON ProductColors.ColorId = Colors.Id;
