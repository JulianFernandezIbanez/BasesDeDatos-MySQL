/*
	Subconsultas, son consultas select detro de otras consultas
*/
use world;

/*
	Ejercicio: 
    Recuperar el pais (Name) que tiene la mayor poblacion (Population) del mundo
    Solucion con subconsultas
*/
select Name, Population 
from country
where Population = (select max(population) from country)
order by Population desc ;

/* 
	Ejercicio:
	Recuperar la ciudad mas poblada y el nombre del pais donde se encuetra dicha ciudad
    Esta es una solucion mas eficiente aplicando subconsultas
 */
select country.name `Nombre del Pais`, country.Region, city.name `Nombre de la ciudad`, city.Population `Poblacion mas alta`
from country left join city on country.Code = city.CountryCode
where city.Population = (select max(Population) from city)
order by city.Population desc;

-- Vamos a usar la BD Jardineria para los siguinete ejemplo
use jardineria;

-- Recuperar el nombre del producto que tiene el mayor precio
select nombre, precio_venta from producto where precio_venta = (select max(precio_venta) from producto);

-- Para los siguinetes ejercicios vamos a usar la tabla tienda
use tienda;

-- Subconsultas en la clausula having
-- Recuperar un listado cono todos los nombres de los fabricantes que tinen el mismo numero de productos que el fabricante ASUS
select fabricante.nombre, count(*) `Numero de productos`
from fabricante join producto on fabricante.id = producto.id_fabricante
group by fabricante.nombre 
having `Numero de productos` = (select count(producto.id_fabricante) from fabricante join producto on fabricante.id = producto.id_fabricante and fabricante.nombre like 'Asus');

-- Ejercicio:
-- Eliminar del resultado anterior el resultado Asus
select fabricante.nombre, count(*) `Numero de productos`
from fabricante join producto on fabricante.id = producto.id_fabricante and fabricante.nombre not like 'Asus'
group by fabricante.nombre 
having `Numero de productos` = (select count(producto.id_fabricante) from fabricante join producto on fabricante.id = producto.id_fabricante and fabricante.nombre like 'Asus');

-- Subconsultas en la clausula from
-- Recuperar el listado de todos los productos que tienen un precio mayor o igual al precio promedio de todos los productos de su mismo fabricante
select * from producto join (select id_fabricante, avg(precio) ` Precio promedio` from producto group by id_fabricante) `Promedio por fabricante` on producto.id_fabricante = `Promedio por fabricante`.id_fabricante
and producto.precio >= `Precio promedio`;

-- Subconsulta para el uso de los operadores basicos de comparacion (>, <, >=, <=)
-- Recuperar todos los productos que tienen un precio mayor o igual al producto mas caro del fabricante Asus
select * from producto join fabricante on fabricante.id = producto.id_fabricante
where precio >= (
	select max(precio) 
    from producto join fabricante on fabricante.id = producto.id_fabricante 
    where fabricante.nombre like 'Asus'
    );
    
-- Subconsultas para el uso de los operadores ANY y ALL
-- Reescribir la consulta anterior para que utilize all
select * from producto join fabricante on fabricante.id = producto.id_fabricante
where precio >= ALL(
	select precio
    from producto join fabricante on fabricante.id = producto.id_fabricante 
    and fabricante.nombre like 'Asus'
    );
    
-- Recuperar el nombre de los fabricantes que tienen productos asociados usando el operador any
select nombre from fabricante where id = any (select id_fabricante from producto);

-- Recuperar el nombre de los fabricantes que no tienen productos asociados
select nombre from fabricante where id != all (select id_fabricante from producto);

-- Subconsultas con los operadores in y not in
-- Recuperar el nombre de los fabricantes que tienen productos asociados 
-- usando el operador in (el operador in es igual a usar = any)
select nombre from fabricante where id in (select id_fabricante from producto);

-- Recuperar el nombre de los fabricantes que no tienen productos asociados
-- usando el operador not in (el operador in es igual a usar != all)
select nombre from fabricante where id not in (select id_fabricante from producto);

-- Para los siguientes ejemplos de in y not in vamos a usar la BD de jardineria
use jardineria;

-- Recuperar un listado de todos los clientes que no han realizado ningun pedido 
-- utilizando  los operadores in y not in
select * from cliente where codigo_cliente not in (select codigo_cliente from pedido);

-- Recuperar los clientes con sus pedidos y el nombre del representante de ventas del cliente
select cliente.nombre_cliente, pedido.codigo_pedido, empleado.nombre `Representante de ventas`
from cliente natural join pedido join empleado on empleado.codigo_empleado = cliente.codigo_empleado_rep_ventas;

-- Uso de los operadores exists y not exists
-- Devolver un listado de los clientes que no han realizado ningun pedido
select * from cliente where not exists (select codigo_cliente from pedido where cliente.codigo_cliente = pedido.codigo_cliente);

-- Consultas con subconsultas correlacionadas
-- Recuperar un listado de todos los productos que tienen un precio mayor o igual a la media de todos los productos de su mismo fabricante
-- usando la base de datos tienda
use tienda;

select *
from producto p1
where p1.precio >= (select avg(p2.precio) from producto p2 where p2.id_fabricante = p1.id_fabricante);

-- Solucion propuesta por Elias
SELECT nombre, precio, id_fabricante
FROM producto prod WHERE EXISTS (
SELECT * FROM producto WHERE prod.precio>= (
SELECT AVG(precio) FROM producto p WHERE p.id_fabricante = prod.id_fabricante)
);

-- Otro ejemplo del operador exists usando la base de datos ejemplo_exists
use ejemplo_exists;

-- Recuperar el tipo de tienda que esta presente en una o mas ciudades
select store_type from stores where EXISTS  (select * from cities_stores where cities_stores.store_type = stores.store_type);


