CREATE DEFINER=`root`@`%` PROCEDURE `Ejemplo_while`(in tope int, out suma int)
BEGIN

	declare cont int;
        
	set cont = 1;
	set suma = 0;
    
    WHILE cont < tope DO
    
		set suma = suma + cont;
		set cont = cont + 1;
    
    END WHILE;

END