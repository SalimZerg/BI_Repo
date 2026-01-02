Use dwh_northwind
Go
-- 2d) Create  values for Dim_Date as needed.

-- Create variables to hold the start and end date
Declare @StartDate datetime = '01/01/1990'
Declare @EndDate datetime = '01/01/1999' 

-- Use a while loop to add dates to the table
Declare @DateInProcess datetime
Set @DateInProcess = @StartDate

While @DateInProcess <= @EndDate
 Begin
 -- Add a row into the date dimension table for this date
 Insert Into sales.dim_date 
 ( [Date], [date_name], [Month], [month_name], [Quarter], [quarter_name], [Year], [year_name] )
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
 -- Add a day and loop again
 Set @DateInProcess = DateAdd(d, 1, @DateInProcess)
 End
-- 2e) Add additional lookup values to DimDates

Set Identity_Insert sales.dim_date On

Insert Into sales.dim_date 
  ( [date_key]
  , [Date]
  , [date_name]
  , [Month]
  , [month_name]
  , [Quarter]
  , [quarter_name]
  , [Year], [Year_Name] )
  Select 
    [Date_Key] = -1
  , [Date] =  Cast('01/01/1900' as nVarchar(50) )
  , [Date_Name] = Cast('Unknown Day' as nVarchar(50) )
  , [Month] = -1
  , [Month_Name] = Cast('Unknown Month' as nVarchar(50) )
  , [Quarter] =  -1
  , [Quarter_Name] = Cast('Unknown Quarter' as nVarchar(50) )
  , [Year] = -1
  , [Year_Name] = Cast('Unknown Year' as nVarchar(50) )
  Union
  Select 
    [Date_Key] = -2
  , [Date] = Cast('02/01/1900' as nVarchar(50) )
  , [Date_Name] = Cast('Corrupt Day' as nVarchar(50) )
  , [Month] = -2
  , [Month_Name] = Cast('Corrupt Month' as nVarchar(50) )
  , [Quarter] =  -2
  , [Quarter_Name] = Cast('Corrupt Quarter' as nVarchar(50) )
  , [Year] = -2
  , [Year_Name] = Cast('Corrupt Year' as nVarchar(50) )
Go
  Set Identity_Insert sales.dim_date  Off
Go