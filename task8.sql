-- Procedure to get orders of a customer by ID
use librarydb;
DELIMITER //
CREATE PROCEDURE GetCustomerOrders(IN cust_id INT)
BEGIN
    SELECT o.order_id, o.product
    FROM Orders o
    WHERE o.customer_id = cust_id;
END //
DELIMITER ;

-- Call the procedure
CALL GetCustomerOrders(1);

-- Function to count orders of a customer
DELIMITER //
CREATE FUNCTION OrderCount(cust_id INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total
    FROM Orders
    WHERE customer_id = cust_id;
    RETURN total;
END //
DELIMITER ;

-- Use the function
SELECT customer_name, OrderCount(customer_id) AS total_orders
FROM Customers;
-- Procedure with conditional logic
DELIMITER //
CREATE PROCEDURE CheckCustomer(IN cust_id INT)
BEGIN
    DECLARE total INT;
    SELECT COUNT(*) INTO total FROM Orders WHERE customer_id = cust_id;

    IF total = 0 THEN
        SELECT 'No Orders Found' AS Message;
    ELSE
        SELECT CONCAT('Customer has ', total, ' orders') AS Message;
    END IF;
END //
DELIMITER ;

-- Call it
CALL CheckCustomer(3);
