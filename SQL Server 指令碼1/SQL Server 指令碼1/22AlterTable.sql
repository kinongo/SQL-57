--alter 修改資料表定義

--在Product資料表中增加一個CateID的欄位
alter   table  [Product]
	add CateID nchar(2) not null

go

--建立Product資料表與Category資料表之間的關聯
alter   table  [Product]
	add foreign key(CateID) references [Category](CateID)
go


alter   table  OrderDetail
	add foreign key(ProductID) references [Product](ProductID)
go

-------------------------------------------------------

--假設在系統施做期間有需求變更,要將MemberPoint欄位刪除
alter table [Member]
	drop column MemberPoint
go



--當這個資料表變更執行時,將會出現相依性的錯誤
--在相依性未解除之前無法刪除 MemberPoint 欄位

--因此我們必須先移除 default constraint,才能刪除 MemberPoint 欄位
alter table [Member]
	drop constraint DF__Member__MemberPo__5070F446
go


alter table [Member]
	drop column MemberPoint
go


