CREATE TABLE [dbo].[dim_date] (

	[date_id] int NOT NULL, 
	[full_date] date NOT NULL, 
	[day_of_week] int NOT NULL, 
	[day_name] varchar(20) NOT NULL, 
	[day_of_month] int NOT NULL, 
	[month_num] int NOT NULL, 
	[month_name] varchar(20) NOT NULL, 
	[quarter] int NOT NULL, 
	[year] int NOT NULL, 
	[is_weekend] bit NOT NULL, 
	[is_holiday] bit NOT NULL
);


GO
ALTER TABLE [dbo].[dim_date] ADD CONSTRAINT pk_dim_date primary key NONCLUSTERED ([date_id]);