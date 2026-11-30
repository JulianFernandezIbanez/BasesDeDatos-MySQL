CREATE PROCEDURE `Handler_demo` ()
BEGIN

	declare continue handler for 1022 set @x = 1;
    
    set @x = 1;
    insert into test.t1 values (1);
    set @x = 2;
	insert into test.t1 values (1);
    set @x = 3;

END
