-- Cursores
-- Nos permiten almacenar un conjunto de registros de una o varias tablas relacionadas
-- En una estructura que podemos ir recorriendo de forma secuencial
-- Es decir registro a registro ir realizando operaciones diferentes en dependencia del cumplimiento de determinadas condiciones

/*
	Propiedades:
    
    - Asensitive: El servidor puede o no realizar una copia de la tabla resultante
    - Read only: Son solo de lectura y no permiten actualizar los registros
    - Nonsrollable: Solo pueden ser recorridos en una direccion y no podemos saltarnos filas
					Por lo general son FORWARD ONLY
	
    Operaciones:
    
	- Declarar el cursor DECLARE. El primer paso a realizar para trabajar con un cursor es declararlo, cuya sintaxis es la siguiente:
        DECLARE cursor_name CURSOR FOR select_statement;
	
    - Una vez declarado  hay que abrirlo con OPEN
		OPEN cursor_name;

	- FETCH: Una vez que el cursor esta abierto podemos ir obteniendo cada una de las filas con FETCH
		FETCH [[NEXT] FROM] cursor_name INTO var_name [, var_name] ...
    
    - Cuando se esta recorriendo un cursor y no quedan mas registros por recorrer se lanza el error NOT FOUND
    que se corresponde con el valor SQLSTATE '02000'. Por lo cual cuando estemos trabajando con cursores es 
    necesario declarar un handler para manejar este error.
		DECLARE CONTINUE HANDLER FOR NOT FOUND ...
        
	- CLOSE. Cuando hemos terminado de trabajar con el cursor tenemos que cerrarlo.
		CLOSE cursor_name

	Ejemplo: Ir leyendo registros de dos tablas e ir insertando en una tercera tabla en dependencia
    del cumplimiento de determinadas condiciones. El sp se llamara cursor_demo_1 y es el siguiente:
		
        DELIMITER $$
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
    
	END$$
	DELIMITER ;

*/

CALL cursor_demo_1();

/*
	Mismo procedimiento pero con el bucle While:
		
        DELIMITER $$
		CREATE DEFINER=`root`@`%` PROCEDURE `cursor_demo_2`()
		BEGIN

		DECLARE done INT DEFAULT FALSE;
		DECLARE a char(16);
		DECLARE b, c int;
		DECLARE cur1 cursor for select id, data from test.t_cursor_1;
		DECLARE cur2 cursor for select i from test.t_cursor_2;
    
		DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
		OPEN cur1;
		OPEN cur2;
    
		WHILE done = FALSE DO
			
			FETCH cur1 into b, a;
			FETCH cur2 into c;
         
			IF NOT done THEN
				IF b < c THEN
					INSERT INTO test.t_cursor_3 VALUES(a,b);
				ELSE 
					INSERT INTO test.t_cursor_3 VALUES(a,c);
				END IF;
			END IF;
        
		END WHILE;
    
		CLOSE cur1;
		CLOSE cur2;
    
	END$$
	DELIMITER ;

*/
CALL cursor_demo_2();

/*
	Ejercicio 1: Realizar el mismo cursor con el bucle REPEAT UNTIL
    SP creado:
		DELIMITER $$
		CREATE DEFINER=`root`@`%` PROCEDURE `cursor_demo_3`()
		BEGIN

			DECLARE done INT DEFAULT FALSE;
			DECLARE a char(16);
			DECLARE b, c int;
			DECLARE cur1 cursor for select id, data from test.t_cursor_1;
			DECLARE cur2 cursor for select i from test.t_cursor_2;
    
			DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
			OPEN cur1;
			OPEN cur2;
    
			REPEAT
			
				FETCH cur1 into b, a;
				FETCH cur2 into c;
         
				IF NOT done THEN
					IF b < c THEN
						INSERT INTO test.t_cursor_3 VALUES(a,b);
					ELSE 
						INSERT INTO test.t_cursor_3 VALUES(a,c);
					END IF;
				END IF;
        
				UNTIL done = TRUE
			END REPEAT;
    
			CLOSE cur1;
			CLOSE cur2;
    
		END$$
		DELIMITER ;

*/
CALL cursor_demo_3();
