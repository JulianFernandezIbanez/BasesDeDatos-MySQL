CREATE DEFINER=`root`@`%` PROCEDURE `cursor_demo_1`()
BEGIN

	DECLARE done INT DEFAULT FALSE;
	DECLARE a char(16);
    DECLARE b, c int;
    DECLARE cur1 cursor for select id, data from test.t_cursor_1;
    DECLARE cur2 cursor for select i from test.t_cursor_2;
    
	DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
    OPEN cur1;
    OPEN cur2;
    
    read_loop: LOOP
			
		FETCH cur1 into b, a;
		FETCH cur2 into c;
         
		IF done THEN
			LEAVE read_loop;
		END IF;
        
        IF b < c THEN
            INSERT INTO test.t_cursor_3 VALUES(a,b);
		ELSE 
			INSERT INTO test.t_cursor_3 VALUES(a,c);
        END IF;
        
    END LOOP read_loop;
    
    CLOSE cur1;
    CLOSE cur2;
    
END