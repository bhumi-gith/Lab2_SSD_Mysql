
DELIMITER //

CREATE PROCEDURE SendWatchTimeReport()

BEGIN

    DECLARE Flag_Name INT DEFAULT FALSE;
    DECLARE Flag_Subscriber_ID INT; 

    DECLARE Cursor_Names_Flag CURSOR FOR

        SELECT DISTINCT SubscriberID
        FROM WatchHistory
        WHERE WatchTime > 0;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET Flag_Name = TRUE;

    OPEN Cursor_Names_Flag;

    Describe_Loop_As: LOOP
    
        FETCH Cursor_Names_Flag INTO Flag_Subscriber_ID; 
        IF Flag_Name THEN
            LEAVE Describe_Loop_As;
        END IF;

        CALL GetWatchHistoryBySubscriber(Flag_Subscriber_ID); 

    END LOOP;

    CLOSE Cursor_Names_Flag; 
END //

DELIMITER ;

CALL SendWatchTimeReport();