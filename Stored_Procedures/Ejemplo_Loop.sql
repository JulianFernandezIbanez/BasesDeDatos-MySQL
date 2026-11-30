CREATE DEFINER=`root`@`%` PROCEDURE `Ejemplo_loop`(in p1 INT)
BEGIN

	label1: LOOP
    
		set p1 = p1 + 1;
        if p1 < 10 then
			iterate label1;
		end if;
		leave label1;
        
    END LOOP label1;

	set @x = p1;
    
END