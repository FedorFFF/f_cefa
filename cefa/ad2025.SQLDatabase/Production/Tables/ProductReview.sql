CREATE TABLE [Production].[ProductReview] (
    [ProductReviewID] INT             NULL,
    [ProductID]       INT             NULL,
    [ReviewerName]    NVARCHAR (50)   NULL,
    [ReviewDate]      DATETIME        NULL,
    [EmailAddress]    NVARCHAR (50)   NULL,
    [Rating]          INT             NULL,
    [Comments]        NVARCHAR (3850) NULL,
    [ModifiedDate]    DATETIME        NULL
);


GO

