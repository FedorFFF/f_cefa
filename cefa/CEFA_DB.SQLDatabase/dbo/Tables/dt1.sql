CREATE TABLE [dbo].[dt1] (
    [Id]       INT              IDENTITY (1, 1) NOT NULL,
    [dt]       DATETIME2 (7)    DEFAULT (getutcdate()) NULL,
    [N1]       NVARCHAR (255)   NOT NULL,
    [D1]       NVARCHAR (MAX)   NULL,
    [Amount]   DECIMAL (18, 2)  NULL,
    [Quantity] INT              NULL,
    [IsActive] BIT              DEFAULT ((1)) NULL,
    [GId]      UNIQUEIDENTIFIER DEFAULT (newid()) NULL,
    [Score]    FLOAT (53)       NULL,
    CONSTRAINT [PK_TestDataTypes] PRIMARY KEY CLUSTERED ([Id] ASC)
);


GO

