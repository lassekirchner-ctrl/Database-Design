VALUES ('Storage', 2);
VALUES ('Desks', 2);
VALUES ('Office chairs', 2);
VALUES('Mahogany Bookshelf', 'A finely hand crafted bookshelf. Made from locally sourced premium Mahogany wood', FALSE, 11, 11199, 1.25, 1, 6)
VALUES('Malå reclineable chair', 'High quality office chair with a solid steel frame. Made from authentic Swedish steel. Seat and support padded with woven cotton of the highest quality. Designed in Malå, Sweden.', FALSE, 37, 7899, 1.25, 1, 4)
VALUES('BioLundi ajdustable desk', 'Convenient ajdustable dest for everyday use. Perfect for the home office. Can easily change from sitting to standing in a moment. 75 cm adjustable distance.', TRUE, 9, 6799, 1.25, 1, 2)

INSERT INTO Users(UserName, SSN, Email_Address, Phone_nr, Password, Newsletter, Street, ZipCode, City, Country)

VALUES('Marla Björkström', '198904183489', 'marlabarla@hotmail.com', '0714713835', 'GnarlyMarla123', FALSE, 'Lyckygatan 2', '75234', 'Uppsala', 'Sweden'),
('Sune Bensson', '199905233519', 'SurrealaSune@bing.com', '07192573546', 'SunesSommar2014', TRUE, 'Luthagsesplanaden 27A', '75255', 'Uppsala', 'Sweden');

INSERT INTO Review(Review_Date, Review_Comment, Rating, User_ID, Product_ID)
VALUES('2026-10-27', 'It is a very pretty chair but can sometimes give me a 
backache after prolonged use. Neck support is somewhat lacking and the lumbar 
support does not match my body. But very stylish and fits well in my home. 
Will put in my sons room since he has moved out.', 3, 1, 7);

UPDATE Department SET Description = 'Appliances, gaming and gadgets for everyone' WHERE DepartmentID = 1;
UPDATE Department SET Description = 'Furniture for your home and office' WHERE DepartmentID = 2;
UPDATE Department SET Description = 'Appliances for everyday life' WHERE DepartmentID = 3;
UPDATE Department SET Description = 'Stylish chairs for work and home' WHERE DepartmentID = 4;
UPDATE Department SET Description = 'Well crafted desks for home and office' WHERE DepartmentID = 5;
UPDATE Department SET Description = 'Shelves, cabinets and other storage' WHERE DepartmentID = 6;
UPDATE Department SET Description = 'Everything a gamer needs' WHERE DepartmentID = 7;
UPDATE Department SET Description = 'Lamps and light fixtures for every room' WHERE DepartmentID = 8;



INSERT INTO Department (Name, ParentID)
VALUES ('Home Appliances',1)

INSERT INTO Product (Product_ID, Product_name, Product_Description,
    Featured, Stock_quantity, Original_price, Tax, Discount, DepartmentID)
VALUES (1, 'PS5', 'Latest and most powerful console from SONY',
    1, 50, 8000.00, 1.25, 1.00, 7);


INSERT INTO Product_Keyword (Keyword, Product_ID)
VALUES ('Gaming', 1);



INSERT INTO Users(UserName, SSN, Email_Address, Phone_nr, 
Password, Newsletter, Street, ZipCode, City, Country)
VALUES('Marla Björkström', '198904183489', 'marlabarla@hotmail.com', '0714713835', 
'GnarlyMarla123', FALSE, 'Lyckygatan 2', '75234', 'Uppsala', 'Sweden'),


INSERT INTO Orders (Order_ID, Order_Date, Status, Date_Last_Change,
    Payment_Reference, Tracking_Number, User_ID)
VALUES (1, '2026-12-02', 'New', '2026-12-02', 'PR00001', NULL, 3);

INSERT INTO Contain (Order_ID, Product_ID, Unit_Price, Quantity)
VALUES (1, 8, 12750.00, 1),
       (1, 13, 186.25, 3);

CREATE VIEW Homepage_topdep AS
SELECT Name, Description, DepartmentID
FROM Department
WHERE ParentID IS NULL;




CREATE OR REPLACE VIEW Homepage_featured AS
SELECT Product_ID, Product_name, Product_Description,
       ROUND(Original_price * Discount * Tax, 2) AS Current_price
FROM Product
WHERE Featured = TRUE;





CREATE VIEW Homepage_txt AS
SELECT Page_name, Title, Body_text FROM Pages WHERE Text_ID = 1;
