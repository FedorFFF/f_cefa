CREATE TABLE [dbo].[covid_json] (

	[id] bigint NULL, 
	[updated] date NULL, 
	[confirmed] bigint NULL, 
	[deaths] bigint NULL, 
	[country_region] varchar(max) NULL, 
	[load_time] datetime2(6) NULL, 
	[confirmed_change] bigint NULL, 
	[deaths_change] bigint NULL, 
	[recovered] bigint NULL, 
	[recovered_change] bigint NULL
);