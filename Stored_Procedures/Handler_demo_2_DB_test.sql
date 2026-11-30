CREATE DEFINER=`root`@`%` PROCEDURE `Handler_demo_2`()
BEGIN

	declare continue handler for SQLSTATE '23000' set @x = 1;
    declare continue handler for 1062 set @x = 1;
    
    set @x = 1;
    insert into test.t1 values (1);
    set @x = 2;
	insert into test.t1 values (1);
    set @x = 3;

END