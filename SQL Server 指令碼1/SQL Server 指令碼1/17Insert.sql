--新增資料
--insert一次只能對一個資料表做
--insert into TableName(ColumeName1,ColumeName2,ColumeName3,...) values(value1,value2,value3,....)

insert into 貨運公司(電話, 貨運公司名稱) values('aaaa' , 'bbbbb')

--但可以一次新增1~N筆資料
insert into 貨運公司(電話, 貨運公司名稱) values('aaaa' , 'bbbbb'),('aaaa' , 'bbbbb'),
('aaaa' , 'bbbbb'),('aaaa' , 'bbbbb'),('aaaa' , 'bbbbb'),('aaaa' , 'bbbbb'),
('aaaa' , 'bbbbb'),('aaaa' , 'bbbbb'),('aaaa' , 'bbbbb'),('aaaa' , 'bbbbb')

--省略欄位名稱的寫法
--值的順序要照原資料表欄位順序
--每一個欄位都要給值
--是identity欄位會自動跳過
--insert into TableName values(value1,value2,value3,....)

insert into 貨運公司 values('aaaa' , 'bbbbb')

select * from 客戶 where 郵遞區號 = ''

insert into 客戶 values('KPPTR','高屏澎東分署','王小姐','掃地阿姨','高雄市前鎮區',NULL,'',null)



--我想複製員工資料表成為另一個資料表並儲存
--select...into....(此指令僅能對不存在的資料表做新增)
select *  into  員工2  from 員工

select *  into  客戶2  from 客戶


--insert into...select....(此指令僅能對已存在的資料表做新增)
insert into 員工2 
select * from 員工
