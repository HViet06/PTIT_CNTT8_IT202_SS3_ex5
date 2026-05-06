/*
	Quantity -5
    ALTER TABLE CART_ITEMS
	ADD CONSTRAINT chk_quantity_positive CHECK (Quantity > 0);
    
    Add trùng sản phẩm đã có trong giỏ
    sử dụng update để cộng dồn, dùng thêm unique
    ALTER TABLE CART_ITEMS
	ADD UNIQUE KEY unique_user_product (UserID, ProductID);
    

*/
-- 4 lệnh dml:

-- add to card
INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
VALUES (1, 101, 1)
ON DUPLICATE KEY UPDATE -- dulicate kiểm tra trùng lặp, key ở đây là primay key hoặc unique key, nếu bị trùng thì sẽ update 
Quantity = Quantity + VALUES(Quantity);

-- view cart
SELECT ProductID, Quantity, AddedDate
FROM CART_ITEMS
WHERE UserID = 1;

-- update quantity
UPDATE CART_ITEMS
SET Quantity = 5
WHERE UserID = 1
AND ProductID = 101;
  
-- reomove item
DELETE FROM CART_ITEMS
WHERE UserID = 1
AND ProductID = 101;