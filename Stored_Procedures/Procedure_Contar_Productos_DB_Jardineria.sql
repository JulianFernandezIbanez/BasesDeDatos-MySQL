CREATE DEFINER=`root`@`%` PROCEDURE `Contar_Producto`(in gama_p varchar(50), out total int)
BEGIN

	select count(*) `Total de productos` from producto where gama = gama_p into total;

END