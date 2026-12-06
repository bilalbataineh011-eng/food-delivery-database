create database FoodDeliveryDB;
GO

use FoodDeliveryDB;
GO


create table Customers (
    CustomerID int primary key,
    FullName varchar(100)  not null,
    Email varchar(100) unique not null,
    Phone varchar(20) unique not null,
    Address varchar(255) not null
    );
    go

    select * from Customers;



    CREATE TABLE Restaurants (
    RestaurantID INT PRIMARY KEY,
    RestaurantName VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    Phone VARCHAR(20) UNIQUE NOT NULL
);
GO

select * from Restaurants;



CREATE TABLE MenuItems (
    MenuItemID INT PRIMARY KEY,
    RestaurantID INT NOT NULL,
    ItemName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurants(RestaurantID)
);
GO   



CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    RestaurantID INT NOT NULL,
    OrderDate DATETIME NOT NULL,
    Status VARCHAR(20) NOT NULL,

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID),

    FOREIGN KEY (RestaurantID)
    REFERENCES Restaurants(RestaurantID)
);
GO




CREATE TABLE OrderItems (
    OrderID INT NOT NULL,
    MenuItemID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (OrderID, MenuItemID),

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    FOREIGN KEY (MenuItemID)
    REFERENCES MenuItems(MenuItemID)
);
GO





INSERT INTO Customers VALUES
(1, 'Ahmad Ali', 'ahmad@example.com', '0790000001', 'Amman'),
(2, 'Omar Khaled', 'omar@example.com', '0790000002', 'Irbid'),
(3, 'Noor Ahmed', 'noor@example.com', '0790000003', 'Amman'),
(4, 'Lina Sami', 'lina@example.com', '0790000004', 'Zarqa'),
(5, 'Mohammad Saleh', 'mohammad@example.com', '0790000005', 'Irbid');
GO

SELECT * FROM Customers;


INSERT INTO Restaurants VALUES
(1, 'Burger House', 'Amman', '0600000001'),
(2, 'Pizza Corner', 'Irbid', '0200000002'),
(3, 'Shawarma Station', 'Zarqa', '0500000003');
GO

SELECT * FROM Restaurants;


INSERT INTO MenuItems VALUES
(1, 1, 'Beef Burger', 3.50),
(2, 1, 'Chicken Burger', 3.00),
(3, 1, 'French Fries', 1.50),
(4, 2, 'Margherita Pizza', 5.00),
(5, 2, 'Pepperoni Pizza', 6.50),
(6, 2, 'Pasta', 4.00),
(7, 3, 'Chicken Shawarma', 2.50),
(8, 3, 'Beef Shawarma', 3.00),
(9, 3, 'Shawarma Meal', 4.50);
GO

SELECT * FROM MenuItems;


INSERT INTO Orders VALUES
(101, 1, 1, '2026-12-01T12:30:00', 'Delivered'),
(102, 2, 2, '2026-12-02T14:00:00', 'Delivered'),
(103, 3, 3, '2026-12-03T16:15:00', 'Preparing'),
(104, 1, 2, '2026-12-04T18:00:00', 'Pending'),
(105, 4, 1, '2026-12-05T19:30:00', 'Cancelled');
GO

SELECT * FROM Orders;

INSERT INTO OrderItems VALUES
(101, 1, 2, 3.50),
(101, 3, 2, 1.50),
(102, 4, 1, 5.00),
(102, 6, 2, 4.00),
(103, 7, 3, 2.50),
(103, 9, 1, 4.50),
(104, 5, 2, 6.50),
(104, 6, 1, 4.00),
(105, 2, 2, 3.00),
(105, 3, 1, 1.50);
GO

SELECT * FROM OrderItems;






SELECT * FROM Customers;

SELECT * FROM Restaurants;

SELECT * FROM MenuItems;

SELECT * FROM Orders;

SELECT * FROM OrderItems;