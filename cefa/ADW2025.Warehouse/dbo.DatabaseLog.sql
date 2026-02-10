--Auto fix: Removed identity constraint on column [DatabaseLogID]. Originally in line 2, column 5.
--Auto fix: Convert column datatype DateTime to DateTime2(6). Originally in line 3, column 21.
--Auto fix: Convert column datatype sysname to VARCHAR(50). Originally in line 4, column 21.
--Auto fix: Convert column datatype sysname to VARCHAR(50). Originally in line 5, column 21.
--Auto fix: Convert column datatype sysname to VARCHAR(50). Originally in line 6, column 21.
--Auto fix: Convert column datatype sysname to VARCHAR(50). Originally in line 7, column 21.
--Auto fix: Convert column datatype NVarChar to VarChar. Originally in line 8, column 21.
--Auto fix: Unique constraints must be NOT ENFORCED. Originally in line 13, column 9. Object name: [PK_DatabaseLog_DatabaseLogID].

CREATE TABLE [dbo].[DatabaseLog] (
    [DatabaseLogID] INT            NOT NULL,
    [PostTime]      DATETIME2 (6)  NOT NULL,
    [DatabaseUser]  [VARCHAR] (50) NOT NULL,
    [Event]         [VARCHAR] (50) NOT NULL,
    [Schema]        [VARCHAR] (50) NULL,
    [Object]        [VARCHAR] (50) NULL,
    [TSQL]          VARCHAR (MAX)  NOT NULL,
    [XmlEvent]      VARCHAR(MAX)       
);

GO

IF EXISTS (SELECT *
           FROM   sys.objects
           WHERE  object_id = OBJECT_ID(N'dbo.DatabaseLog')
                  AND type IN (N'U'))
    ALTER TABLE [dbo].[DatabaseLog]
        ADD CONSTRAINT [PK_DatabaseLog_DatabaseLogID] PRIMARY KEY NONCLUSTERED ([DatabaseLogID] ASC) NOT ENFORCED;

GO

