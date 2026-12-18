use GoodStore
go

--建立資料表

--建立產品資料表
create table [Product](
	ProductID nchar(5) primary key,  --主索引鍵約束
	ProductName nvarchar(40) not null,
	ProductPrice money not null default 100 check(ProductPrice>=0), --在該欄位上設定預設值約束及條件約束
	ProductDescription nvarchar(200),
	Picture nvarchar(12) not null,
	CreatedDate datetime not null default getdate() --在該欄位上設定預設值約束(使用函數取得值)
)
go

--會員資料表
create table [Member](
	MemberID nchar(6) primary key,
	[Name] nvarchar(30) not null,
	Gender bit not null,
	MemberPoint int not null default 0,
	Account nvarchar(12) not null unique,  --unique約束(值不可重複,但可以null值)
	[Password] nvarchar(20) not null,
	CreatedDate datetime not null default getdate() 
)
go


--訂單資料表
create table [Order](
	OrderID nchar(12) not null primary key, 
	OrderDate datetime not null default getdate(),
	MemberID nchar(6) not null,
	ContactName nvarchar(30) not null,
	ContactAddress nvarchar(100) not null,
	foreign key(MemberID) references [Member](MemberID)

)
go

--訂單明細資料表
create table OrderDetail(
	OrderID nchar(12) not null,
	ProductID nchar(5) not null,
	Qty int not null default 1,
	Price money not null check(Price>=0),
	primary key(OrderID,ProductID),
	foreign key(OrderID) references [Order](OrderID)
)
go


--產品類別資料表
create table Category(
	CateID nchar(2) not null primary key,
	CateName nvarchar(20) not null
)
go
