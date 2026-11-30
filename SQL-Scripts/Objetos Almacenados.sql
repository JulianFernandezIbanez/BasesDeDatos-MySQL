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


-- Variante 2 de Contar producto
/*
	Proceso creado:
    
    DELIMITER $$
	CREATE DEFINER=`root`@`%` PROCEDURE `Contar_Producto_2`(in gama_p varchar(50), out total int)
	BEGIN

		set total = (select count(*) from producto where gama = gama_p);

	END$$
	DELIMITER ;

*/
call Contar_Producto_2(@gamaProducto, @res);
select concat("Productos de la gama ", @gamaproducto, " son ",@res) ``;

/* 
	Tipos de parametros en los procedimientos almacenados

	- 1º de Entrada (IN): Se indica poniendolo delante del nombre del parametro (in gama_p varchar(50))
	  Los parametros de entrada su valor no se pueden modificar
      
	- 2º de salida (OUT): Se indica poniendolo delante del nombre del parametro (out total int)
	  Cuando se invoca empieza con un valor inicial y cuando finaliza el SP puede modificarse
    
    - 3º de entrada/salida (INOUT): Combinacion de los tipos IN y OUT.
    
*/

/*
	Tipos de variables en MySQL
    
    - Variables locales: Se declaran utilizando la palabra reservada DECLARE dentro de una SP,
      una funcion, un Trigger, un Cursor, etc. 
      Puede usar la palabra reservada DEFAULT para ponerle un valor por defecto.
      NOTA: El alcance de validez de una variable local es el bloque (BEGIN .. END) donde se declara.
      Ejemplo: DECLARE var1 varchar(45) DEFAULT ''
    
    
    - Variables definidas por el usuario en el ambito de la sesion: Se declaran precedidas por el caracter @.
      Tienen validez durante la sesion, por ende, cuando se cierra la sesion se pierde su validez.
      Ejemplo : @gamaProducto
    
    
    - Variables del sistema: Se utilizan para la configuracion de MySQL y estan precedidas por @@.
	  No se recomiendan crear variables precediads por estos caracteres.
      Ejemplo: @@lc_time_names
        
*/

-- Creacion de una funcion

/*
	Funcion que devuelve el total de productos de una gama que se recibe como parametro
    
    Funcion creada:
    
    DELIMITER $$
	DEFINER=`root`@`%` FUNCTION `Contar_Producto_Function`(gama_p VARCHAR(50)) RETURNS int
    DETERMINISTIC
	BEGIN
	
		DECLARE total INT unsigned Default 0;
    
		SET total = (SELECT count(*) from producto where gama = gama_p);

		RETURN total;
    
	END$$
	DELIMITER ;

*/
select concat("Productos de la gama ", @gamaproducto, " son ",Contar_Producto_Function(@gamaproducto)) ``;

/*
	Caracteristicas de la funcion
    
    Despues de la definicion del tipo de dat que devolvera la funcion (RETURNS) 
    debemos indicar las caracteristicas de la funcion. Las opciones son las siguientes:
    
    - DETERMINISTIC: Una funcion es determinista si y solo si devuelve siempre el mismo resultado
      cuando se utilizan los mismos parametros de entrada.
      
	- NOT DETERMINISTIC: Una funcion es NO determinista si no siempre devuelve el mismo resultado,
      aunque se utilicen los mismos parametros de entrada. En muchos sistemas de Gestion de Base de Datos
      es la caracteristica que se selecciona por defecto si no se establece una caracteristica concreta
      
	- CONTAINS SQL: Indica que la funcion contienen sentencias de SQL, pero no contiene centencias de
      Manipulacion de datos (DML) y tambien existe el grupo DDL (Data Definition Language)
      
	- NO SQL: La funcion NO contiene sentencias de SQL
    
    - READS SQL DATA: Indica que la funcion NO modifica los datos de la base de datos y que contienen sentencias
      de lectura de datos como SELECT
    
    - MODIFIES SQL DATA: 
      
	
*/