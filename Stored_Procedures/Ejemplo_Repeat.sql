CREATE DEFINER=`root`@`%` PROCEDURE `Ejemplo_repeat`(in tope int, out suma int)
BEGIN

		declare cont int;
        
        set cont = 1;
        set suma = 0;
        
        REPEAT
			
            set suma = suma + cont;
            set cont = cont + 1;
        
		UNTIL cont > tope
            
        END REPEAT;

END