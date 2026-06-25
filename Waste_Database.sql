select StationId,StationName from dimstation order by StationId asc;

-- ================ --

select TripId,Waste from facttrips where Waste>40;

-- ================ --

select DateId,AVG(Waste) as Average_Waste from facttrips group by DateId;
-- ================ --

select TruckName,COUNT(TruckId) as count from dimtruck group by TruckName;
-- ================ --

select S.StationName as city_name,sum(F.Waste) as Waste 
from dimstation S left outer join facttrips F 
on S.StationId = F.StationId 
group by S.StationName;

-- ================ --

select D.QuarterName , min(F.waste) as Minimum_waste
from facttrips F left outer join dimdate D
on F.DateId = D.DateId and D.Year = 2019
group by D.QuarterName;

-- =============== --

select max(FT.Waste),DS.StationName,DD.QuarterName
from facttrips FT left outer join dimstation DS
on FT.StationId=DS.StationId left outer join dimdate DD
on FT.DateId=DD.DateId 
where DD.QuarterName = 'Q1'
and DS.StationName like "%Sao Paulo%"
group by DD.QuarterName,DS.StationName;

-- ================ --

select DD.WeekDayName,DT.TruckName,AVG(FT.Waste) as Average_Waste
from facttrips FT left outer join dimtruck DT 
on FT.Truckid = DT.Truckid left outer join dimdate DD
on FT.DateId=DD.DateId 
where TruckName like "%Volvo%"
group by DD.WeekDayName,DT.TruckName
Order by Avg(FT.Waste) DESC;

-- ================= --

select DS.StationName,DD.date, a.Waste
from (Select StationId, DateId, Waste, rank() over (partition by StationId order by Waste desc) as rnk
From facttrips) a left outer join dimdate DD 
on a.dateId = DD.DateId left outer join dimstation DS 
on a.StationId = DS.StationId
where a.rnk=1;



