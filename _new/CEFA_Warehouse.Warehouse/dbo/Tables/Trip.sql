CREATE TABLE [dbo].[Trip] (

	[TripID] bigint IDENTITY NOT NULL, 
	[DateID] int NULL, 
	[MedallionID] int NULL, 
	[HackneyLicenseID] int NULL, 
	[PickupTimeID] int NULL, 
	[DropoffTimeID] int NULL
);


GO
ALTER TABLE [dbo].[Trip] ADD CONSTRAINT PK_Trip primary key NONCLUSTERED ([TripID]);