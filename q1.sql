USE mysqllab2;

Delimiter //

CREATE PROCEDURE ListAllSubscribers()
BEGIN
	DECLARE Done INT DEFAULT FALSE;
    DECLARE Subscriber_Name VARCHAR(100);
    
    DECLARE Cursor_Names CURSOR FOR
     SELECT SubscriberName FROM Subscribers;
     
	DECLARE CONTINUE HANDLER FOR NOT FOUND SET Done = TRUE;

	OPEN Cursor_Names;
    Describe_Loop: LOOP
		FETCH Cursor_Names INTO Subscriber_Name;
        IF Done THEN
			LEAVE Describe_Loop;
		END IF;
	SELECT concat('Subcriber Name is: ', Subscriber_Name) AS SUBNAME;
    END LOOP;
    ClOSE Cursor_Names; 
END //

Delimiter ;

CALL ListAllSubscribers();