-- Ejemplos de tablas temporales y derivadas
-- Para estos ejemplos vamos a usar la tabla de empresa
use empresa;

-- Eliminar los telefonos correspondientes a un empleado concreto
-- Esto se va a realizar en el marco de una transaccion para evitar problemas
start transaction;

	delete from telefonos where empleado_id = 2;

-- rollback;
-- commit;

-- Variante nº 1: crear una tabla temporal con todos los id de la tabla telefonos
create temporary table if not exists ids select id from telefonos;
table ids;

start transaction;

	delete from telefonos where id in (table ids) and empleado_id = 2;

rollback;
-- commit;

-- Variante nº 2: Utilizar una tabla derivada
start transaction;

	delete telefonos from telefonos join (select id from telefonos) dt on telefonos.id = dt.id where telefonos.empleado_id = 2;

rollback;
-- commit;