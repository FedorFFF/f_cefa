CREATE TABLE [dbo].[DimPromotion] (

	[PromotionKey] int NOT NULL, 
	[PromotionAlternateKey] int NULL, 
	[EnglishPromotionName] varchar(510) NULL, 
	[SpanishPromotionName] varchar(510) NULL, 
	[FrenchPromotionName] varchar(510) NULL, 
	[DiscountPct] float NULL, 
	[EnglishPromotionType] varchar(100) NULL, 
	[SpanishPromotionType] varchar(100) NULL, 
	[FrenchPromotionType] varchar(100) NULL, 
	[EnglishPromotionCategory] varchar(100) NULL, 
	[SpanishPromotionCategory] varchar(100) NULL, 
	[FrenchPromotionCategory] varchar(100) NULL, 
	[StartDate] datetime2(6) NOT NULL, 
	[EndDate] datetime2(6) NULL, 
	[MinQty] int NULL, 
	[MaxQty] int NULL
);


GO
ALTER TABLE [dbo].[DimPromotion] ADD CONSTRAINT AK_DimPromotion_PromotionAlternateKey unique NONCLUSTERED ([PromotionAlternateKey]);
GO
ALTER TABLE [dbo].[DimPromotion] ADD CONSTRAINT PK_DimPromotion_PromotionKey primary key NONCLUSTERED ([PromotionKey]);