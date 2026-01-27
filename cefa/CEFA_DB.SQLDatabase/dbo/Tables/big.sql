CREATE TABLE [dbo].[big] (
    [ID1]       INT            NULL,
    [ID2]       INT            NULL,
    [MathValue] FLOAT (53)     NULL,
    [HashValue] VARBINARY (64) NULL,
    [CreatedAt] DATETIME       DEFAULT (getdate()) NULL
);


GO

