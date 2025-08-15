

DELIMITER //

CREATE PROCEDURE AddSubscriberIfNotExists(IN Subsciber_Name_New VARCHAR(100))

BEGIN
    DECLARE Create_New_ID INT;

    IF NOT EXISTS (
        SELECT 1
        FROM subscribers
        WHERE SubscriberName = Subsciber_Name_New
    ) THEN
    
        SELECT IFNULL(MAX(SubscriberID), 0) + 1 INTO Create_New_ID
        FROM subscribers;

        INSERT INTO subscribers (SubscriberID, SubscriberName, SubscriptionDate)
        VALUES (Create_New_ID, Subsciber_Name_New, CURDATE());

        SELECT CONCAT('Hey, You are the New Subscriber  ', Subsciber_Name_New, '" Your information is added Successfully.') AS New_Subscriber;
    ELSE
        SELECT CONCAT('Hey You have already Subscribed   ', Subsciber_Name_New, 'Your information already exists.') AS Already_Present_Subscriber;
    END IF;
END //

DELIMITER ;


CALL AddSubscriberIfNotExists('Pretty Zinda');
CALL AddSubscriberIfNotExists('Shah Rukh Khan');
CALL AddSubscriberIfNotExists('Gal Gadot');
