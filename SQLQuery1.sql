CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    ContactNumber VARCHAR(15),
    Email VARCHAR(100),
    StreetAddress VARCHAR(100),
    Barangay VARCHAR(50),
    City VARCHAR(50)
);


CREATE TABLE [Order] (
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    OrderDate DATETIME DEFAULT GETDATE(),
    OrderType VARCHAR(20), 

    TotalAmount DECIMAL(10,2),
    Status VARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


CREATE TABLE Cake (
    CakeID INT PRIMARY KEY IDENTITY(1,1),
    CakeType VARCHAR(50),
    Price DECIMAL(10,2)
);


CREATE TABLE Icing (
    IcingID INT PRIMARY KEY IDENTITY(1,1),
    IcingType VARCHAR(50),
    Price DECIMAL(10,2)
);


CREATE TABLE Topping (
    ToppingID INT PRIMARY KEY IDENTITY(1,1),
    ToppingType VARCHAR(50),
    Price DECIMAL(10,2)
);


CREATE TABLE Customization (
    CustomizationID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT NOT NULL,
    CakeID INT NOT NULL,
    PersonalizedMessage VARCHAR(200),
    MixedFlavors VARCHAR(100),
    SpecialInstructions VARCHAR(200),
    FOREIGN KEY (OrderID) REFERENCES [Order](OrderID),
    FOREIGN KEY (CakeID) REFERENCES Cake(CakeID)
);


CREATE TABLE Billing (
    BillingID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT NOT NULL,
    PaymentMethod VARCHAR(30),
    AmountPaid DECIMAL(10,2),
    PaymentDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (OrderID) REFERENCES [Order](OrderID)
);


CREATE TABLE Delivery (
    DeliveryID INT PRIMARY KEY IDENTITY(1,1),
    OrderID INT NOT NULL,
    DeliveryType VARCHAR(20),
    DeliveryDate DATE,
    DeliveryTime TIME,
    StreetAddress VARCHAR(100),
    Barangay VARCHAR(50),
    City VARCHAR(50),
    FOREIGN KEY (OrderID) REFERENCES [Order](OrderID)
);


CREATE TABLE OrderDetails (
    OrderID INT NOT NULL,
    CakeID INT NOT NULL,
    Quantity INT,
    Subtotal DECIMAL(10,2),
    PRIMARY KEY (OrderID, CakeID),
    FOREIGN KEY (OrderID) REFERENCES [Order](OrderID),
    FOREIGN KEY (CakeID) REFERENCES Cake(CakeID)
);


CREATE TABLE CakeIcing (
    CakeID INT NOT NULL,
    IcingID INT NOT NULL,
    PRIMARY KEY (CakeID, IcingID),
    FOREIGN KEY (CakeID) REFERENCES Cake(CakeID),
    FOREIGN KEY (IcingID) REFERENCES Icing(IcingID)
);


CREATE TABLE CakeTopping (
    CakeID INT NOT NULL,
    ToppingID INT NOT NULL,
    PRIMARY KEY (CakeID, ToppingID),
    FOREIGN KEY (CakeID) REFERENCES Cake(CakeID),
    FOREIGN KEY (ToppingID) REFERENCES Topping(ToppingID)
);

INSERT INTO Cake (CakeType, Price) VALUES
('Chocolate Cake', 100.00),
('Vanilla Cake', 200.00),
('Red Velvet Cake', 300.00),
('Mocha Cake', 400.00),
('Cheesecake', 500.00);

INSERT INTO Icing (IcingType, Price) VALUES
('Buttercream', 100.00),
('Whipped Cream', 150.00),
('Chocolate Ganache', 200.00),
('Fondant', 250.00),
('Cream Cheese', 300.00);

INSERT INTO Topping (ToppingType, Price) VALUES
('Cherries', 10.00),
('Sprinkles', 20.00),
('Oreo Crumbs', 20.00),
('Fresh Fruits', 40.00),
('Nuts', 50.00);

