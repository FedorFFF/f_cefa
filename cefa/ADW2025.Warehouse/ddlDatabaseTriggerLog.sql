--Auto fix: Convert column datatype sysname to VARCHAR(50). Originally in line 7, column 21.
--Auto fix: Convert column datatype sysname to VARCHAR(50). Originally in line 8, column 21.
--Auto fix: Convert column datatype sysname to VARCHAR(50). Originally in line 9, column 24.
--Auto fix: Convert column datatype NVarChar to VarChar. Originally in line 22, column 23.
--Auto fix: Convert column datatype sysname to VARCHAR(50). Originally in line 37, column 17.
--Auto fix: Convert column datatype sysname to VARCHAR(50). Originally in line 39, column 17.
--Auto fix: Convert column datatype sysname to VARCHAR(50). Originally in line 40, column 17.

/*
CREATE TRIGGER [ddlDatabaseTriggerLog]
    ON DATABASE
    FOR DDL_DATABASE_LEVEL_EVENTS
    AS BEGIN
           SET NOCOUNT ON;
           DECLARE @data AS XML;
           DECLARE @schema AS VARCHAR (50);
           DECLARE @object AS VARCHAR (50);
           DECLARE @eventType AS VARCHAR (50);
           SET @data = EVENTDATA();
           SET @eventType = @data.value('(/EVENT_INSTANCE/EventType)[1]', 'sysname');
           SET @schema = @data.value('(/EVENT_INSTANCE/SchemaName)[1]', 'sysname');
           SET @object = @data.value('(/EVENT_INSTANCE/ObjectName)[1]', 'sysname');
           IF @object IS NOT NULL
               PRINT '  ' + @eventType + ' - ' + @schema + '.' + @object;
           ELSE
               PRINT '  ' + @eventType + ' - ' + @schema;
           IF @eventType IS NULL
               PRINT CONVERT (VARCHAR (MAX), @data);
           INSERT  [dbo].[DatabaseLog] ([PostTime], [DatabaseUser], [Event], [Schema], [Object], [TSQL], [XmlEvent])
           VALUES                     (GETDATE(), CONVERT (VARCHAR (50), CURRENT_USER), @eventType, CONVERT (VARCHAR (50), @schema), CONVERT (VARCHAR (50), @object), @data.value('(/EVENT_INSTANCE/TSQLCommand)[1]', 'nvarchar(max)'), @data);
       END;

GO

DISABLE TRIGGER [ddlDatabaseTriggerLog]
    ON DATABASE;

GO
*/
