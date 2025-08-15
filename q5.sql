

DELIMITER //

CREATE PROCEDURE Print_All_Subscribers_WatchHistory()
BEGIN
    DECLARE Flag_Number INT DEFAULT 0;
    DECLARE Each_Subscriber_Id INT;


    DECLARE Cursor_All_Subscribers CURSOR FOR
        SELECT SubscriberID FROM Subscribers;

    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET Flag_Number = 1;


    OPEN Cursor_All_Subscribers;

    All_subscriber_Loop: LOOP

        FETCH Cursor_All_Subscribers INTO Each_Subscriber_Id;

        IF Flag_Number THEN
            LEAVE All_subscriber_Loop; -- Exit the loop
        END IF;

        CALL GetWatchHistoryBySubscriber(Each_Subscriber_Id);
    END LOOP;


    CLOSE Cursor_All_Subscribers;
END //

DELIMITER ; 

CALL Print_All_Subscribers_WatchHistory();

