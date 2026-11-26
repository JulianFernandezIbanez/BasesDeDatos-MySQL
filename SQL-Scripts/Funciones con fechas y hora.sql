-- Funciones con fechas y hora
-- Utilizaremos la bd de jardineria
use jardineria;

-- Recuperar la fecha actual (AAAA-MM-DD fecha canonica de almacenamiento de fecha)
select curdate() `Fecha actual`;

-- Sumar 31 dias a la fecha actual
select DATE_ADD(CURDATE(), INTERVAL 31 day); 

-- Recuperar el nombre del dia de hoy
select DAYNAME(CURDATE());

/* Para poder mostrar el nombre de los dias de la semana y los meses del año, 
 * en un idioma concreto */

-- Primero: Recuperamos el valor de la variable que nos permite establecer el idioma
select @@lc_time_names;

-- Para establecer el idioma a español de España
set @@lc_time_names = 'es_ES';


-- Recuperar los pedidos que se han efectuado en los ultimos 5 dias del mes 
use jardineria;

-- Variante 1
select * from pedido where fecha_pedido >= date_sub(last_day(fecha_pedido), interval 5 day);

-- Variante 2 : usando el operador between (el parametro mas pequeño el primero)
select * from pedido where fecha_pedido between last_day(fecha_pedido) - 5 and last_day(fecha_pedido);

-- Variante 3: Usando la funcion datediff()
select * from pedido where datediff(last_day(fecha_pedido), fecha_pedido) <= 5;



