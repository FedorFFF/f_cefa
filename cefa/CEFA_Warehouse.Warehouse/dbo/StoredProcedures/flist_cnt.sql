create PROCEDURE flist_cnt
-- Field list Count of table
	@tname varchar(max) = 'a_schema.a2'
AS
	declare @o_id int
	set @o_id = object_id( @tname )

	select 	COUNT(name) from sys.syscolumns 	where id = @o_id