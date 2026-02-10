CREATE TABLE [Person].[Password] (
    [BusinessEntityID] INT              NULL,
    [PasswordHash]     VARCHAR (128)    NULL,
    [PasswordSalt]     VARCHAR (10)     NULL,
    [rowguid]          UNIQUEIDENTIFIER NULL,
    [ModifiedDate]     DATETIME         NULL
);


GO

