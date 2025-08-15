

Delimiter //

CREATE PROCEDURE  GetWatchHistoryBySubscriber(IN Watch_Time_Subscriber_Subcriber_ID INT)

BEGIN

	SELECT S.Title, W.WatchTime
	FROM Shows S
	JOIN WatchHistory W ON s.ShowID = w.ShowID
	WHERE W.SubscriberID = Watch_Time_Subscriber_Subcriber_ID;
    
END //

Delimiter ;

CALL GetWatchHistoryBySubscriber(2);