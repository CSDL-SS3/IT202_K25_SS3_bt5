CREATE DATABASE IF NOT EXISTS dtb_SS3;
USE dtb_SS3;

CREATE TABLE Cart_Items (
    CartItemID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT,
    ProductID INT,
    Quantity INT,
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Cart_Items (UserID, ProductID, Quantity)
SELECT 1, 101, 1
WHERE NOT EXISTS (
    SELECT 1 FROM Cart_Items 
    WHERE UserID = 1 AND ProductID = 101
);

UPDATE Cart_Items
SET Quantity = Quantity + 1
WHERE UserID = 1 AND ProductID = 101;


SELECT * FROM Cart_Items
WHERE UserID = 1;

UPDATE Cart_Items
SET Quantity = 5
WHERE UserID = 1 AND ProductID = 101 AND 5 > 0;

DELETE FROM Cart_Items
WHERE UserID = 1 AND ProductID = 101;

UPDATE Cart_Items
SET Quantity = 1
WHERE Quantity <= 0;

SELECT * FROM Cart_Items;