--view
--(חיבור הטבלאות מחירים , אירועים , לקוחות,צלמים , (לצורך הפונקציות
go
alter view eventAndPrice as
select [CustomerId],[EeventId],[dateEvent],[WorkHours],[fatherName],[dbo].[Prices].Price as basePrice,[motherName],[dbo].[Eventes].photographerId,[dbo].[Eventes].[Price],[dbo].[Photographers].[lastName]as photographerLastName,[firstName] as photographerFirstName 
from[dbo].[Photographers]left join[dbo].[Eventes]
on[dbo].[Photographers].Id=[dbo].[Eventes].photographerId
inner join[dbo].[Customers] 
on [dbo].[Customers].id=[dbo].[Eventes].CustomerId
  join[dbo].[Prices]
 on [dbo].[Eventes].priceId=[dbo].[Prices].Id
 --view-בדיקת ה
select*from eventAndPrice

--הוספת עמודה לטבלת הזמנות
go
alter table[dbo].[Eventes]
add
price smallint

--function-מחירים
--הנחה 10% ליתומים
go
alter function newPrice(@id smallint,@eventId smallint)returns int as
begin
declare @p int
select @p=basePrice*0.1 from eventAndPrice
where[CustomerId]= @id and [fatherName]is null or[motherName] is null and [EeventId]=@eventId
return @p
end
--בדיקת הפונקציה
print dbo.newPrice(2,3)

go
--מחיר גבוה יותר ב10% לשמחות בחודשי בין הזמנים
alter function newPrice1(@id smallint,@eventId smallint)returns int as
begin
declare @p1 int
select @p1=basePrice*0.1 from eventAndPrice
where @id=[CustomerId] and MONTH([dateEvent])in('4','8','10')and [EeventId]=@eventId
return @p1
end
--בדיקת הפונקציה
print dbo.newPrice1(2,3)

--פונקציה המעדכנת הנחה של5% בחודשים בהם יש פחות אירועים: אייר ותמוז- ספירת העומר ושלושת השבועות
go
alter function newPrice2(@id smallint,@eventId smallint)returns int as
begin
declare @p2 int
select @p2=basePrice*0.05 from eventAndPrice
where @id=[CustomerId] and MONTH([dateEvent])in('5','7')and [EeventId]=@eventId
return @p2
end
--בדיקת הפונקציה
print dbo.newPrice2(2,3)

--הוספת 100 ש"ח על כל שעת עבודה נוספת מעבר ל-5 שעות עבודה
go
alter function newPrice3(@id smallint,@eventId smallint)returns int as
begin
declare @p3 int
select @p3=([WorkHours]-5)*100 from eventAndPrice
where [CustomerId]=@id and [EeventId]=@eventId
return @p3
end
--בדיקת הפונקציה
print dbo.newPrice3(2,37)

--פורצדורה המחשבת מחיר סופי ובתוכה סמן המעדכן את כל השורות
go
alter procedure EndPrice1 as
begin
declare salary1 cursor for
select  EeventId, [CustomerId]  from[dbo].[Eventes]
open salary1
declare @endP int

declare @idC smallint
declare @idE smallint
--where [CustomerId]=@idC and [EeventId]=@eventId
fetch next from salary1 into @idE,@idC

while @@FETCH_STATUS=0
begin
select @endP=
(basePrice-isnull(dbo.newPrice(@idC,@idE),0)+isnull(dbo.newPrice1(@idC,@idE),0)-isnull(dbo.newPrice2(@idC,@idE),0)+
isnull(dbo.newPrice3(@idC,@idE),0))
from[dbo].[eventAndPrice]
update [dbo].[Eventes]
set [dbo].[Eventes].price=@endP
where [CustomerId]=@idC and [EeventId]=@idE 
fetch next from salary1 into @idE,@idC

end
close salary1
Deallocate salary1 
end
--בדיקת הפורצדורה
exec EndPrice1
select*from [dbo].[eventAndPrice]

-----------------פורצדורה המעדכנת העלאת משכורת לצלם עפ"י מספר אירועים בחודש האחרון------------------------------
go
--update השאילתה בלי פקודת 
select id ,countEvents,sumPrice,  case 
when countEvents> 2 then sumPrice*0.8
when countEvents> 4 then sumPrice*0.8
else  sumPrice*0.8
end newPrice
from(
select id,count(*) as countEvents, sum(eventes.price) as sumPrice
from [Photographers] join eventes
on Photographers.Id= eventes.photographerId
where DATEDIFF(MONTH,[dateEvent],GETDATE())<=1
group by id)q1

-------פורצדורה המעדכנת משכורת לכל צלם עפ"י מספר אירועים--------
go
alter procedure salaryss as
begin
 update [dbo].[Photographers]
 set salary=case 
	when countEvents> 2 then sumPrice*0.7
	when countEvents> 4 then sumPrice*0.8
	else  sumPrice*0.65
	end
from  (select id,count(*) as countEvents, sum(eventes.price) as sumPrice
from [Photographers] join eventes
on Photographers.Id= eventes.photographerId
where DATEDIFF(MONTH,[dateEvent],GETDATE())<=1
group by id)q1
where q1.id=[Photographers].id
end

exec salaryss
select*from [dbo].[Photographers]

--(טריגר הבודק שהזמנת האירוע שמעדכנים אינו יוצא בשבת(שישי לילה,שבת בוקר,שבת צהרים
go
alter trigger isGood on[dbo].[Eventes] for insert as
begin
declare @id smallint
select @id=[EventTimingId] from inserted
declare @day varchar(20)
select @day=[dayInWeek] from inserted
if(@id=(select [dbo].[EventTiming].Id from[dbo].[EventTiming]where[EventTimingName]='בוקר'or[EventTimingName]='צהרים'
and @day='שבת'))
begin
print'"זכור את יום השבת לקדשו"'
rollback
end
else
if(@id=(select [dbo].[EventTiming].Id from[dbo].[EventTiming]where[EventTimingName]='ערב'
and @day='שישי'))
begin
print'"זכור את יום השבת לקדשו"'
rollback
end
else
print'ההזמנה נקלטה בהצלחה'
end
--בדיקת הטריגר
insert into [dbo].[Eventes] values(2,1,2,'2024-08-01','ביתר',2,3,8,'שישי',null)
insert into [dbo].[Eventes] values(2,1,2,'2024-06-01','ביתר',2,3,8,'שני',null)

--פורצדורה המעדכנת הנחה של 500 ש"ח ללקוחות שהזמינו מעל 3 פעמים בשנתיים האחרונות
go
alter procedure updateCost(@id smallint) as
if exists((select q1.*,[dateEvent], [Price]from [dbo].[eventAndPrice]
join
(select count(*) as countC,[CustomerId]
from [dbo].[eventAndPrice]
where [CustomerId]=@id
group by[CustomerId])q1
on q1.CustomerId=[dbo].[eventAndPrice].CustomerId
where YEAR([dateEvent])>=YEAR(getdate())-2  and countC>=2 ))
begin
update [dbo].[eventAndPrice]
set [Price]=[Price]-500
end
exec updateCost 2
--בדיקת הפורצדורה
select*from [dbo].[eventAndPrice]

--פונקציה המחזירה טבלה- לכל צלם את כל הלקוחות שלו
go
alter function PhotographersAndCustomers(@id smallint ) returns table 
return 
select[Id],[lastName] ,[phoneNumber],[Email],'Photographers'as 'type' from[dbo].[Photographers]
where Id=@id
union
select [Id],[lastName],[phoneNumber],[Email], 'Customers'from[dbo].[Customers]
where [Id] in(select CustomerId from[dbo].[eventAndPrice]where[photographerId] =@id)

--בדיקת הפונקציה
select*from PhotographersAndCustomers (7)



