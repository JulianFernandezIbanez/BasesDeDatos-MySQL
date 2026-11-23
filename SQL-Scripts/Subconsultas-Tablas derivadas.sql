-- Consultas con tablas derivadas

-- Creacion de una tabla temporal la cual solo existira durante la sesion que tienes iniciada
create TEMPORARY table t1 (s1 INT NOT NULL, s2 CHAR(5) NOT NULL, s3 FLOAT NOT NULL);

-- Insertar valores dentro de la tabla
insert INTO t1 VALUES (1,'hola',2.0);

table t1;

-- Creacion de la tabla derivada
-- Variante nº 1 (Sin definir alias para los campos)
select s1,s2,s3 from (select s1,s2,s3 from t1) dt;

-- Variante nº 2 (Definiendo alias en los campos de la subconsulta)
select sb1,sb2,sb3 from (select s1 sb1, s2 sb2, s3 sb3 from t1) d where sb1 > 1;

-- variante nº 3 (Agregando una lista entre parentesis con los nombres que le vamos a asignar a los campos de la expresion de tabla)
select sb1, sb2, sb3 from (select * from t1) dt (sb1, sb2, sb3);

-- Preparando las condiciones para utilizar una tabla derivada en un tipo de consulta que no se puede efectuar sin la tabla derivada, o una tabla temporal
-- Creamos una tabla temporal con registros repetidos
create TEMPORARY table t2 (c1 INT NOT NULL);

insert INTO t2 VALUES (2), (2), (2), (4), (4), (5), (5), (5);

table t2;

-- Obtener el promedio de la suma de los valores que son iguales
select AVG(SUM(c1)) from t2 group by c1;

-- La sentencia anterior de error, siendo este un uso invalido de la clausula group by
select AVG(SUM(c1)) from t2;

-- Eliminande el group by sigue mostrando el error, por ende el error se soluciona creando una tabla derivada
select AVG(sumc1) `Promedio de la suma` from (select sum(c1) sumc1 from t2 group by c1) dt;

