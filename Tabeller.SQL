USE ht26_2_1dl301_group_6


;CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Description VARCHAR(200),
    ParentID INT,

    FOREIGN KEY (ParentID)
        REFERENCES Department(DepartmentID)
);
CREATE TABLE Product(
    Product_ID INT  AUTO_INCREMENT UNIQUE NOT NULL,
    Product_name VARCHAR(200) NOT NULL,
    Product_Description VARCHAR(300) NOT NULL,
    Featured BOOLEAN NOT NULL DEFAULT FALSE,
    Stock_quantity INT NOT NULL DEFAULT 0,
    Original_price DECIMAL(8,2) NOT NULL,
    Tax Decimal(3,2) NOT NULL DEFAULT 1,
    Discount Decimal (3,2) NOT NULL DEFAULT 1,
    PRIMARY KEY (Product_ID),
    DepartmentID INT NOT NULL,
        FOREIGN KEY(DepartmentID) REFERENCES Department (DepartmentID)
);

CREATE TABLE Product_Keyword(
    Keyword VARCHAR(30) NOT NULL,
    Product_ID INT NOT NULL,
    PRIMARY KEY (Product_ID, Keyword),
    FOREIGN KEY(Product_ID) REFERENCES Product (Product_ID)
);

CREATE TABLE Users(
    User_ID INT PRIMARY KEY,
    UserName VARCHAR(100) NOT NULL,
    SSN CHAR(12) NOT NULL UNIQUE,

    Street VARCHAR(100) NOT NULL,
    ZipCode VARCHAR(5) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Country VARCHAR(50) NOT NULL,

    Email_Address VARCHAR(100) NOT NULL UNIQUE,
    Phone_nr VARCHAR(12) NOT NULL,
    Password VARCHAR(50) NOT NULL,
    Newsletter BOOLEAN NOT NULL DEFAULT FALSE
    );


CREATE TABLE Orders(
    Order_ID INT PRIMARY KEY,
    Order_Date DATE NOT NULL,
    Status VARCHAR(100) NOT NULL,
    Date_Last_Change DATE NOT NULL,
    Payment_Reference VARCHAR(64) NOT NULL,
    Tracking_Number VARCHAR(100),
    User_ID INT NOT NULL,
    FOREIGN KEY (User_ID)
        REFERENCES Users(User_ID)
);

CREATE TABLE Contain(
    Order_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    Unit_Price DECIMAL(8,2) NOT NULL,
    Quantity INT NOT NULL,
    PRIMARY KEY(Order_ID, Product_ID),

    FOREIGN KEY(Order_ID)
        REFERENCES Orders(Order_ID),
    FOREIGN KEY(Product_ID)
        REFERENCES Orders(Product_ID)

);





CREATE TABLE Review(
    Review_ID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    Review_Date DATE NOT NULL,
    Review_Comment VARCHAR(400),
    Rating TINYINT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    User_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID),
    FOREIGN KEY (User_ID) REFERENCES User(User_ID) 
);

ALTER TABLE Department
DROP FOREIGN KEY Department_ibfk_1;

ALTER TABLE Product
DROP FOREIGN KEY Product_ibfk_1;

ALTER TABLE Department
MODIFY DepartmentID INT NOT NULL AUTO_INCREMENT;

ALTER TABLE Department
ADD FOREIGN KEY (ParentID) REFERENCES Department (DepartmentID);

ALTER TABLE Product
ADD FOREIGN KEY (DepartmentID) REFERENCES Department (DepartmentID);

INSERT INTO Department (Name, ParentID)
VALUES ('Electronics', NULL)

INSERT INTO Department (Name, ParentID)
VALUES ('Furniture', NULL)

ALTER TABLE Orders
DROP FOREIGN KEY Orders_ibfk_1;

ALTER TABLE Review
DROP FOREIGN KEY Reviews_ibfk_2;

ALTER TABLE Users
MODIFY User_ID INT NOT NULL AUTO_INCREMENT;

ALTER TABLE Orders
ADD FOREIGN KEY (User_ID) REFERENCES Users (USer_ID);

ALTER TABLE Review
ADD FOREIGN KEY (User_ID) REFERENCES Users (User_ID);

ALTER TABLE Contain
DROP FOREIGN KEY Contain_ibfk_1;

ALTER TABLE Orders
MODIFY Order_ID INT NOT NULL AUTO_INCREMENT;

ALTER TABLE Contain
ADD FOREIGN KEY (Order_ID) REFERENCES Orders (Order_ID)


UPDATE Department SET Description = 'Appliances, gaming and gadgets for everyone' WHERE DepartmentID = 1;
UPDATE Department SET Description = 'Furniture for your home and office' WHERE DepartmentID = 2;
UPDATE Department SET Description = 'Appliances for everyday life' WHERE DepartmentID = 3;
UPDATE Department SET Description = 'Stylish chairs for work and home' WHERE DepartmentID = 4;
UPDATE Department SET Description = 'Well crafted desks for home and office' WHERE DepartmentID = 5;
UPDATE Department SET Description = 'Shelves, cabinets and other storage' WHERE DepartmentID = 6;
UPDATE Department SET Description = 'Everything a gamer needs' WHERE DepartmentID = 7;
UPDATE Department SET Description = 'Lamps and light fixtures for every room' WHERE DepartmentID = 8;




CREATE TABLE Pages (
    Text_ID INT AUTO_INCREMENT PRIMARY KEY,
    Page_name VARCHAR(50) NOT NULL,
    Titel VARCHAR(150),
    Brödtext TEXT
);

INSERT INTO Pages (Page_name, Titel, Brödtext)
VALUE ('Homepage', 'Hej och välkommen till Databas dropshipco', 'Shoppa på!')

CREATE VIEW Homepage_txt AS
SELECT Page_name, Titel, Brodtext FROM Pages WHERE Text_ID = 1;

CREATE VIEW Homepage_featured AS
SELECT Product_name, Product_description, ROUND(Original_price * Discount * Tax, 2), Product_ID
FROM Product WHERE Featured = TRUE;

CREATE VIEW Homepage_topdep AS
SELECT Name, Description, DepartmentID
FROM Department WHERE ParentID IS NULL;


;
CREATE VIEW On_sale AS SELECT Product_name, Original_price, Discount
FROM Product WHERE Discount < 1
ORDER BY Discount ASC;

USE ht26_2_1dl301_group_6 ;


CREATE VIEW Department_Products AS
SELECT p.DepartmentID, p.Product_name,
       p.Product_Description, p.Product_ID,
       ROUND(p.Original_price * p.Discount * p.Tax, 2) AS Retail_price,
       ROUND(AVG(Review.Rating), 2) AS Average_rating
FROM Product p 
LEFT JOIN Review ON Review.Product_ID = p.Product_ID
GROUP BY p.Product_ID, p.Product_name, p.Product_Description,
         p.Original_price, p.Discount, p.Tax;
USE ht26_2_1dl301_group_6 ;
SELECT * FROM Department_Products 


ORDER BY Average_Rating DESC;

-- Creating indexes for Keyword and Discount
USE ht26_2_1dl301_group_6 ;

CREATE INDEX idxproduct_discount
ON Product(Discount);

CREATE INDEX idxKeyword
ON Product_Keyword(Keyword)



