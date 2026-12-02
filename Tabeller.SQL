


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
