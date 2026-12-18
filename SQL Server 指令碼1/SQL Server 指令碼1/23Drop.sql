--drop

drop table [Member] --這裡會發生參考完整性限制的問題


---------------------------------------------

--1. 移除Member與Order之間的關聯(刪掉Order資料表上的F.K 約束)
alter table [Order]
	drop constraint FK__Order__MemberID__5535A963
go
--2. 再刪除Member資料表
drop table [Member]
go

---------------------------------------------------

--如果我只是要刪除某個table裡的資料
delete from [Member]  --刪除member資料表裡的資料本體,語法屬於DML

truncate table [Member] --刪除member資料表裡的資料本體,語法屬於DDL



--刪除整個資料庫
use 北風
go

drop database 北風

