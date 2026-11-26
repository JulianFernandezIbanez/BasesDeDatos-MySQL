-- Objetos almacenados

-- Tipos de objetos almacenados
	-- 1: Funciones (Funciones definidas por el usuario)
    -- 2: Procedimientos Almacenados (Se crea con la sentencia CREATE PROCEDURE y se llama con CALL. Se guardan a nivel de la BD)
    
	-- 3: Triggers (Son creados por los DBA y odiados por los programadores)
    
-- Creacion del primer porcedimiento almacenado (SP)
-- Listar los productos de una gama concreta (Usaremos la BD de jardineria)
use jardineria;
/*
	Proceso creado:
    Se usa el DELIMITER para modificar temporalmente el caracter separador que se utiliza para delimitar las sentencias de SQL, en este caso el ;
    
	DELIMITER $$
	DEFINER=`root`@`%` PROCEDURE `Listar_Productos`(in gama_p VARCHAR (50))
	BEGIN
	
		select * from producto where gama = gama_p;

	END$$
	DELIMITER ;	
    
    Para declarar variables usa la siguiente sintaxis : set @nombreDeLaVariable = valor de la variable;
    Otra forma de declarar variables usamos declare nombreDeLaVariable;
    
*/

set @gamaProducto = "Frutales";
call Listar_Productos(@gamaProducto);

-- Contar los productos de una gama concreta y devolver el resultadoDELIMITER $$


/*
	Proceso Creado:
    
	DELIMITER $$
	CREATE DEFINER=`root`@`%` PROCEDURE `Contar_Producto`(in gama_p varchar(50), out total int)
	BEGIN

		select count(*) `Total de productos` from producto where gama = gama_p into total;

	END$$
	DELIMITER ;
    
    para usar los parametros de salida de un procedimiento almacenado usamos un select
    Usamos concat para que el resultado sea mas vistoso

*/
call Contar_Producto(@gamaProducto, @res);
select concat("Productos de la gama ", @gamaproducto, " son ",@res) ``;


