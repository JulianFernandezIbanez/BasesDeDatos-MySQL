CREATE FUNCTION `Comparacion_Simple` (n int, m int)
RETURNS VARCHAR(50)
NO SQL
BEGIN
	
    DECLARE s VARCHAR(50);
    
    IF n > m 
		THEN SET s = '>';
    ELSEIF n = m
		THEN SET s = '=';
	ELSEIF n < m
		THEN SET s = '<';
    END IF;
    
    SET s = concat(n,' ',s,' ',m);
    
	RETURN s;
    
END
