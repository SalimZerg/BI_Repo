
--- Load csv file into staging table
BULK INSERT [DWEvents].[dbo].[staging]
FROM 'C:\SSIS_manip\eventsFile.csv' --location with filename
WITH
(
FIELDTERMINATOR = '\,',
ROWTERMINATOR = '\n',
FIRSTROW = 2
)
GO


-- Load DimDates 
Declare @StartDate datetime = '01/01/2014'
Declare @EndDate datetime = '12/31/2014' 
-- Use a while loop to add dates to the table
Declare @DateInProcess datetime
Set @DateInProcess = @StartDate

While @DateInProcess <= @EndDate
 Begin
 -- Add a row into the date dimension table for this date
 Insert Into [DWEvents].[dbo].DimDates 
 ( [Date], [DateName], [Month], [MonthName], [Quarter], [QuarterName], [Year], [YearName] )
 Values ( 
  @DateInProcess -- [Date]
  , DateName( weekday, @DateInProcess )  -- [DateName]  
  , Month( @DateInProcess ) -- [Month]   
  , DateName( month, @DateInProcess ) -- [MonthName]
  , DateName( quarter, @DateInProcess ) -- [Quarter]
  , 'Q' + DateName( quarter, @DateInProcess ) + ' - ' + Cast( Year(@DateInProcess) as nVarchar(50) ) -- [QuarterName] 
  , Year( @DateInProcess )
  , Cast( Year(@DateInProcess ) as nVarchar(50) ) -- [YearName] 
  )
  Set @DateInProcess = DateAdd(d, 1, @DateInProcess)
  End
go

--Load DimEvents
insert into [DWEvents].[dbo].dimEvents
select DISTINCT [EventName]=REPLACE(UPPER(EventName),' ','_'), [EventCategory]=UPPER(EventCategory) from [DWEvents].[dbo].[staging] ;
go

--Load factVisits
insert into [DWEvents].[dbo].[factVisits]
select DISTINCT dd.DateKey, de.EventKey , UPPER(stg.[EventTiming]),stg.[NbVisits]  
from [DWEvents].[dbo].[staging] stg
 JOIN [DWEvents].[dbo].[dimEvents] de
ON REPLACE(UPPER(stg.[Eventname]),' ','_') = de.EventName and stg.[EventCategory] = de.EventCategory
JOIN [DWEvents].[dbo].[DimDates] dd
ON cast (stg.[EventDate] as date) = dd.[Date] ;
go

