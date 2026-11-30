-- Manejo de errores usando DECLARE HANDLER
/*
	Documentacion: https://dev.mysql.com/doc/refman/9.7/en/declare-handler.html
    
    Sintaxis
    
    DECLARE handler_action HANDLER
    FOR condition_value [, condition_value] ...
    statement

	handler_action: {
		CONTINUE
	| EXIT
	| UNDO
	}

	condition_value: {
		mysql_error_code
	| SQLSTATE [VALUE] sqlstate_value
	| condition_name
	| SQLWARNING
	| NOT FOUND
	| SQLEXCEPTION
	}
    
*/

-- Ejemplo 1: Declare continue handler
-- Maneja el error (1022) o la condicion (SQLSTATE '23000') que se genera cuando se intenta insertar un registro en una tabla
-- Que generaria una clave duplicada

	-- Paso 1: Crear una base de datos test, usarla y crear una tabla para los ejemplos
    use test;
    
    /* 
		Paso 2: Creacion del procedimiento almacenado
    
		DELIMITER $$
		DEFINER=`root`@`%` PROCEDURE `Handler_demo`()
		BEGIN

			declare continue handler for SQLSTATE '23000' set @x = 1;
    
			set @x = 1;
			insert into test.t1 values (1);
			set @x = 2;
			insert into test.t1 values (1);
			set @x = 3;

		END$$
		DELIMITER ;

    */


CALL Handler_demo();
select @x;

/*
	Ejercicio 1 : Modificar el SP anterior para manejar una condicion llamada "registro duplicado"
    
    Proceso creado:
    DELIMITER $$
	CREATE DEFINER=`root`@`%` PROCEDURE `Handler_demo_2`()
	BEGIN

		declare continue handler for SQLSTATE '23000' set @x = 1;
		declare continue handler for 1062 set @x = 1;
    
		set @x = 1;
		insert into test.t1 values (1);
		set @x = 2;
		insert into test.t1 values (1);
		set @x = 3;

	END$$
	DELIMITER ;

*/
CALL Handler_demo_2();
select @x;

/*
	
    Ejemplo 2: Declare exit handler
    
    Maneja el error (1022) o la condicion (SQLSTATE '23000') que se genera cuando se intenta insertar un registro en una tabla
    que generaria una clave duplicada
    
    El proceso seria el mismo que en el ejemplo anterior pero usando EXIT en vez de CONTINUE:
    
    DELIMITER $$
	CREATE DEFINER=`root`@`%` PROCEDURE `Handler_demo_exit`()
	BEGIN

		declare exit handler for SQLSTATE '23000' set @x = 1;
    
		set @x = 1;
		insert into test.t1 values (1);
		set @x = 2;
		insert into test.t1 values (1);
		set @x = 3;

	END$$
	DELIMITER ;
    
    Previamente usamos TRUNCATE para eliminar los registros de la tabla t1
    truncate table t1;

*/
CALL Handler_demo_exit();
select @x;

/*
	Ejercicio 2: Modificar el SP anterior para salir y no hacer absolutamente nada, es decir, no ejecutar
    ninguna sentencia SQL:
    
    DELIMITER $$
	CREATE DEFINER=`root`@`%` PROCEDURE `Handler_demo_exit_2`()
	BEGIN

		declare exit handler for SQLSTATE '23000' begin end;
    
		set @x = 1;
		insert into test.t1 values (1);
		set @x = 2;
		insert into test.t1 values (1);
		set @x = 3;

	END$$
	DELIMITER ;

*/
CALL Handler_demo_exit_2();
select @x;

