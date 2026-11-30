/*
	Sentencias Compuestas
    
    Es un bloque que puede contener varias sentencias

*/

-- Estructuras de control (Flow Control Construct) tambien llamado sentencias para el control del flujo de ejecucion de un script

-- 1: Sentencias Condicionales: Evaluan una condicion, es decir, una expresion que tiene que dar como resultado un boolean
/* 
	IF-THEN-ELSE
    
    Sintaxis :
    IF search_condition THEN statement_list
		[ELSEIF search_condition THEN statement_list] ...
		[ELSE statement_list]
	END IF

 */
 
 -- Ejemplo: Crear la funcion Comparacion_Simple
 
 /*
	Funcion Creada:
    
    DELIMITER $$
	CREATE DEFINER=`root`@`%` FUNCTION `Comparacion_Simple`(n int, m int) RETURNS varchar(50) CHARSET utf8mb4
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
    
	END$$
	DELIMITER ;

 */
 
select Comparacion_Simple(1,1) `Resultado`;
 
-- Sentencia condicional CASE
-- Se suele uasr para cuando hay que evaluar muchas condiciones

/*
	
    Sintaxis:
    CASE case_value
		WHEN when_value THEN statement_list
		[WHEN when_value THEN statement_list] ...
		[ELSE statement_list]
	END CASE

	O:

	CASE
		WHEN search_condition THEN statement_list
		[WHEN search_condition THEN statement_list] ...
		[ELSE statement_list]
	END CASE
    
*/

-- Ejemplo: Mostrar un mensaje de relacion con el dia de la semena que se recibe como paramentro
/*
	
    Procedimiento Creado:
    
    DELIMITER $$
	CREATE DEFINER=`root`@`%` PROCEDURE `Ejemplo_case`(in diaSemana varchar(50), out mensaje varchar(100))
	BEGIN
	
		DECLARE dia varchar(50) default '';
	
		SET dia = diaSemana;

		CASE dia
		
			WHEN 'Lunes' THEN SET mensaje = 'Hoy es lunes';
			WHEN 'Martes' THEN SET mensaje = 'Hoy es martes';
			WHEN 'Miercoles' THEN SET mensaje = 'Hoy es miercoles';
			WHEN 'Jueves' THEN SET mensaje = 'Hoy es jueves';
			WHEN 'Viernes' THEN SET mensaje = 'Hoy es viernes';
			WHEN 'Sabado' THEN SET mensaje = 'Hoy es sabado';
			WHEN 'Domingo' THEN SET mensaje = 'Hoy es domingo';
			ELSE SET mensaje = 'Por favor introduce un dia de la semana';
    
		END CASE;

	END$$
	DELIMITER ;

*/
SET @dia = 'Viernes';

CALL Ejemplo_case(@dia,@resultadoDia);

select @resultadoDia;

-- Ejercicio 1: Crear una funcion que reciba como parametro una fecha y le extraiga el dia de la semana
-- y muestre un mensaje en dependencia del dia de la semana en cuestion, es decir, muy similar al SP Ejemplo_case
/*
	El resultado del ejercicio es el siguiente:
	
	DELIMITER $$
	CREATE DEFINER=`root`@`%` FUNCTION `Mostrar_dia_semana`(dia date) RETURNS varchar(50) CHARSET utf8mb4
    READS SQL DATA
	BEGIN
	
		DECLARE msg VARCHAR(50);
		DECLARE diaSemana VARCHAR(50);
    
		SET diaSemana = (SELECT dayname(dia));
    
		CASE diaSemana
		
			WHEN 'lunes' THEN SET msg = 'Hoy es lunes';
			WHEN 'martes' THEN SET msg = 'Hoy es martes';
			WHEN 'miercoles' THEN SET msg = 'Hoy es miercoles';
			WHEN 'jueves' THEN SET msg = 'Hoy es jueves';
			WHEN 'viernes' THEN SET msg = 'Hoy es viernes';
			WHEN 'sabado' THEN SET msg = 'Hoy es sabado';
			WHEN 'domingo' THEN SET msg = 'Hoy es domingo';
			ELSE SET msg = CONCAT('Valor no reconocido: ', IFNULL(diaSemana, 'NULL'));
    
		END CASE;

		RETURN msg;
	END$$
	DELIMITER ;

*/
select Mostrar_dia_semana('2020-05-01') `Resultado`;

-- Sentencias Repetitivas o bucle
-- Permiten ejecutar un grupo de sentencias mientras/hasta que se cumpla una condicion determinada

/*
	Sintaxis:
    1- LOOP
    
		[begin_label:] LOOP
		statement_list
		END LOOP [end_label]
    
    2- REPEAT 
    
		[begin_label:] REPEAT
		statement_list
		UNTIL search_condition
		END REPEAT [end_label]
    
    3- WHILE
    
		[begin_label:] WHILE search_condition DO
		statement_list
		END WHILE [end_label]
    
*/ 

/*
	Ejemplo:
    1- LOOP: Crear un SP que incremente el valor de un parametro de entrada hasta que se alcance el valor de 10
    
		DELIMITER $$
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
    
		END$$
		DELIMITER ;

    
    2- REPEAT: Mismo procedimiento que el ejemplo de loop pero con repeat
    
		DELIMITER $$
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

	END$$
	DELIMITER ;

    
    3- WHILE: Mismo ejemplo que en las 2 otras sentencias pero usando whileEjemplo_repeat
    
		DELIMITER $$
		CREATE DEFINER=`root`@`%` PROCEDURE `Ejemplo_while`(in tope int, out suma int)
		BEGIN

			declare cont int;
        
			set cont = 1;
			set suma = 0;
    
			WHILE cont <= tope DO
    
				set suma = suma + cont;
				set cont = cont + 1;
    
			END WHILE;

		END$$
		DELIMITER ;


*/ 
 -- Ejecucion ejemplo loop
set @p1 = 1;
call Ejemplo_loop(@p1);
select @x;

-- Ejecucion ejemplo repeat
set @t1 = 10;
call Ejemplo_repeat(@t1, @suma);
select @suma;

-- Ejecucion ejemplo while
call Ejemplo_while(@t1, @suma);
select @suma;


