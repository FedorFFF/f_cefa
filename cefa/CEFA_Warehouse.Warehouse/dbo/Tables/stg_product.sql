CREATE TABLE [dbo].[stg_product] (

	[product_num] int NOT NULL, 
	[product_name] varchar(500) NULL, 
	[category] varchar(255) NULL, 
	[brand] varchar(255) NULL, 
	[price] decimal(18,2) NULL
);


GO
ALTER TABLE [dbo].[stg_product] ADD CONSTRAINT pk_stg_product primary key NONCLUSTERED ([product_num]);