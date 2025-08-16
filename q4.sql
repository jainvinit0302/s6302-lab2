DELIMITER //
CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE sub_id INT;
    DECLARE has_watched INT;
    DECLARE cur CURSOR FOR SELECT SubscriberID FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO sub_id;
        IF done THEN
            LEAVE read_loop;
        END IF;

        SELECT COUNT(*) INTO has_watched 
        FROM WatchHistory WHERE SubscriberID = sub_id;

        IF has_watched > 0 THEN
            CALL GetWatchHistoryBySubscriber(sub_id);
        END IF;
    END LOOP;
    CLOSE cur;
END //
DELIMITER ;
