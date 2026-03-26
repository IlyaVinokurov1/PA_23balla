-- ============================================
-- СОЗДАНИЕ БАЗЫ ДАННЫХ ShoeStore2
-- ============================================

USE master;
GO

-- Удаляем базу если существует
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'ShoeStore2')
BEGIN
    ALTER DATABASE ShoeStore2 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ShoeStore2;
END
GO

CREATE DATABASE ShoeStore2;
GO

USE ShoeStore2;
GO

-- ============================================
-- ТАБЛИЦА Users (пользователи)
-- ============================================

CREATE TABLE Users (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Login NVARCHAR(50) NOT NULL,
    Password NVARCHAR(50) NOT NULL,
    FullName NVARCHAR(100) NOT NULL,
    Role NVARCHAR(20) NOT NULL
);

-- Заполнение Users (3 записи) - ВСЕ ПОЛЯ ЗАПОЛНЕНЫ
INSERT INTO Users (Login, Password, FullName, Role) VALUES 
('admin', 'admin123', N'Иванов Иван Иванович', 'Admin'),
('manager', 'manager123', N'Петров Петр Петрович', 'Manager'),
('client', 'client123', N'Сидорова Анна Сергеевна', 'Client');

-- ============================================
-- ТАБЛИЦА Categories (категории)
-- ============================================

CREATE TABLE Categories (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);

-- Заполнение Categories (3 записи)
INSERT INTO Categories (Name) VALUES 
(N'Кроссовки'),
(N'Ботинки'),
(N'Сандалии');

-- ============================================
-- ТАБЛИЦА Manufacturers (производители)
-- ============================================

CREATE TABLE Manufacturers (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);

-- Заполнение Manufacturers (3 записи)
INSERT INTO Manufacturers (Name) VALUES 
('Nike'),
('Adidas'),
('Reebok');

-- ============================================
-- ТАБЛИЦА Suppliers (поставщики)
-- ============================================

CREATE TABLE Suppliers (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);

-- Заполнение Suppliers (3 записи)
INSERT INTO Suppliers (Name) VALUES 
(N'ООО "СпортТрейд"'),
(N'ИП "ОбувьОпт"'),
(N'ЗАО "МегаСпорт"');

-- ============================================
-- ТАБЛИЦА Products (товары) - ВСЕ ПОЛЯ ЗАПОЛНЕНЫ, НЕТ NULL
-- ============================================

CREATE TABLE Products (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(200) NOT NULL,
    Description NVARCHAR(1000) NOT NULL,
    Price DECIMAL(18,2) NOT NULL,
    Quantity INT NOT NULL,
    Discount DECIMAL(5,2) NOT NULL,
    Unit NVARCHAR(20) NOT NULL,
    ImagePath NVARCHAR(500) NOT NULL,
    CategoryId INT NOT NULL,
    ManufacturerId INT NOT NULL,
    SupplierId INT NOT NULL,
    FOREIGN KEY (CategoryId) REFERENCES Categories(Id),
    FOREIGN KEY (ManufacturerId) REFERENCES Manufacturers(Id),
    FOREIGN KEY (SupplierId) REFERENCES Suppliers(Id)
);

-- Заполнение Products (3 записи) - ВСЕ ПОЛЯ ЗАПОЛНЕНЫ
INSERT INTO Products (Name, Description, Price, Quantity, Discount, Unit, ImagePath, CategoryId, ManufacturerId, SupplierId) VALUES 
('Nike Air Max', N'Легкие кроссовки с воздушной подушкой для бега', 8990.00, 25, 10, N'пара', N'C:\Users\misti\Downloads\deepseek_mermaid_20260323_11c6ca.png', 1, 1, 1),
('Adidas Superstar', N'Классические кожаные кроссовки повседневные', 7590.00, 15, 20, N'пара', N'C:\Users\misti\Downloads\deepseek_mermaid_20260323_11c6ca.png', 1, 2, 2),
('Reebok Classic', N'Универсальные кроссовки для повседневной носки', 6490.00, 5, 5, N'пара', N'C:\Users\misti\Downloads\deepseek_mermaid_20260323_11c6ca.png', 1, 3, 3);

-- ============================================
-- ТАБЛИЦА Orders (заказы) - ВСЕ ДАТЫ ЗАПОЛНЕНЫ
-- ============================================

CREATE TABLE Orders (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Article NVARCHAR(50) NOT NULL,
    Status NVARCHAR(50) NOT NULL,
    PickupAddress NVARCHAR(200) NOT NULL,
    OrderDate DATETIME NOT NULL,
    DeliveryDate DATETIME NOT NULL,
    UserId INT NOT NULL,
    FOREIGN KEY (UserId) REFERENCES Users(Id)
);

-- Заполнение Orders (3 записи) - ВСЕ ДАТЫ ЗАПОЛНЕНЫ
INSERT INTO Orders (Article, Status, PickupAddress, OrderDate, DeliveryDate, UserId) VALUES 
('ORD-001', N'Выполнен', N'г. Москва, ул. Тверская, д. 10', '2025-03-20', '2025-03-22', 3),
('ORD-002', N'В обработке', N'г. Санкт-Петербург, Невский пр., д. 25', '2025-03-25', '2025-03-30', 3),
('ORD-003', N'Доставляется', N'г. Казань, ул. Баумана, д. 5', '2025-03-26', '2025-04-01', 2);

-- ============================================
-- ТАБЛИЦА OrderProducts (связь заказов и товаров)
-- ============================================

CREATE TABLE OrderProducts (
    OrderId INT NOT NULL,
    ProductId INT NOT NULL,
    Quantity INT NOT NULL,
    PRIMARY KEY (OrderId, ProductId),
    FOREIGN KEY (OrderId) REFERENCES Orders(Id) ON DELETE CASCADE,
    FOREIGN KEY (ProductId) REFERENCES Products(Id) ON DELETE CASCADE
);

-- Заполнение OrderProducts (связи)
INSERT INTO OrderProducts (OrderId, ProductId, Quantity) VALUES 
(1, 1, 2),
(1, 2, 1),
(2, 1, 1),
(3, 3, 3);

-- ============================================
-- ПРОВЕРКА ДАННЫХ (ВСЕ ЗАПИСИ ДОЛЖНЫ ПОКАЗАТЬСЯ)
-- ============================================

SELECT '=== Users ===' as Info;
SELECT * FROM Users;

SELECT '=== Categories ===' as Info;
SELECT * FROM Categories;

SELECT '=== Manufacturers ===' as Info;
SELECT * FROM Manufacturers;

SELECT '=== Suppliers ===' as Info;
SELECT * FROM Suppliers;

SELECT '=== Products ===' as Info;
SELECT * FROM Products;

SELECT '=== Orders ===' as Info;
SELECT * FROM Orders;

SELECT '=== OrderProducts ===' as Info;
SELECT * FROM OrderProducts;