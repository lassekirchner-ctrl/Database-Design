CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    Name         VARCHAR(50) NOT NULL,
    ParentID     INT REFERENCES Department(DepartmentID)  -- recursive FK, NULL for roots
);


CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    Product name VARCHAR(50) NOT NULL,
    StockQuantity INT NOT NULL NOT NEGATIVE,
    Description VARCHAR(200) NOT NULL,
    Featured BOOLEAN DEFAULT FALSE NOT NULL,
    FOREGIN KEY (DepartementID) REFERENCE Departement(DepertementID)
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
    Department_ID INT NOT NULL,
        FOREIGN KEY(Department_ID) REFERENCES Department (Department_ID)
);

CREATE TABLE Review (
    Review_ID INT PRIMARY KEY,
    Comment VARCHAR (200),
    ReviewDate DATE NOT NULL, 
    Rating INT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    UserID REFERENCES AppUser(UserID),
    ProductID INT NOT NULL References Product(Product ID)
);

CREATE TABLE Product_Keyword(
    Keyword VARCHAR(30) NOT NULL,
    Product_ID INT NOT NULL,
    PRIMARY KEY (Product_ID, Keyword),
    FOREIGN KEY(Product_ID) REFERENCES Product (Product_ID)
);


CREATE TABLE App_User(
    Newsletter BOOLEAN DEFAULT FALSE NOT NULL,
    User,
    SSN INT NOT NULL,
)

USE ht26_2_1dl301_group_6 ;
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
