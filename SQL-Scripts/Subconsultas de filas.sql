-- Subconsultas de fila
-- Preparacion
-- Comprobar las si las tablas existen y si existen se eliminan
drop table if exists t1;
drop table if exists t2;

create temporary table t1 (c1 int not null, c2 int not null, c3 int not null);
create temporary table t2 (c1 int not null, c2 int not null, c3 int not null);

insert into t1 values (1,2,3), (2,2,2), (3,3,3);
insert into t2 values (5,5,5), (2,2,2), (4,4,4), (3,3,3);

table t1;
table t2;

-- Ejemplo de subconsulta de fila
select c1,c2,c3 from t1 where row(c1,c2,c3) in (select c1,c2,c3 from t2);

-- Creacion de tabla temporal a partir de una tabla existente
use world;

drop table if exists t3;

create temporary table t3 select Code ,Name, Continent, Region, SurfaceArea, IndepYear, Population from country;

-- Modificar la tabla t3 para que code sea la primary key
alter table t3 add constraint primary key (Code);

describe t3;
table t3;

-- Ejercicio:
-- Eliminar de la tabla t3 los paises que tienen menos de 4 lenguas oficiales
-- Para comprobar los resultado crear la tabla t5 donde se encontrarian todos los paises con menos de 4 lenguas oficiales

start transaction;

	delete from t3 where Code in (select Code from t5);
    
rollback;
-- commit;

drop table if exists t5;

create temporary table t5 select c.Code, c.Name AS Pais, count(cl.Language) as OfficialLanguage 
from country c left join countrylanguage cl  on c.Code = cl.CountryCode and cl.IsOfficial = 'T' 
group by c.Code, c.Name 
having count(cl.Language) < 4;

table t5;