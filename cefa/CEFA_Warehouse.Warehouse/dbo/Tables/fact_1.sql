CREATE TABLE [dbo].[fact_1] (

	[sales_id] bigint NOT NULL, 
	[date_id] int NOT NULL, 
	[product_id] bigint NOT NULL, 
	[qty] int NOT NULL, 
	[price_unit] decimal(18,2) NULL, 
	[sum_total] decimal(18,2) NULL, 
	[sum_discount] decimal(18,2) NULL, 
	[perc_margin] decimal(18,4) NULL
);


GO
ALTER TABLE [dbo].[fact_1] ADD CONSTRAINT pk_fact_1 primary key NONCLUSTERED ([sales_id]);