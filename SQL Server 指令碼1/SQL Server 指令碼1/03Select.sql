--資料篩選(查資料時有條件)
--字串條件

select *
from 客戶
where 連絡人職稱='董事長'


select *
from 客戶
where 公司名稱='山山銀行'


select *
from 客戶
where 公司名稱='山山'

--字串的篩選資料值需完全一致
---------------------------------

--如果用主索引搜尋，會比用非主索引搜尋快很多
--搜尋結果資料筆數為1或0筆
select *
from 客戶
where 客戶編號='FRANS'  --主索引搜尋


-----------------------------------
--日期時間條件
select * from 員工
where 雇用日期 >= '1994/1/1'

-----------------------------------
--日期時間條件
select * from 員工
where 雇用日期 >= '1994/1/1' and 出生日期<='1960/12/31'


--數值資料條件
--查詢產品庫存量為0且未下架的資料
select *
from 產品資料
where 庫存量=0 and 已下架=0

--查詢產品安全存量小於10的資料
select *
from 產品資料
where 安全存量<10


--查詢哪些產品的庫存小於安全存量
select *
from 產品資料
where 庫存量<安全存量


--查詢哪些產品的需要採購
select *
from 產品資料
where 安全存量>庫存量+已訂購量 and 已下架=0


--請找出 尚未出貨 的訂單
select *
from 訂單資料
where 送貨日期 is null


--逾期且未出貨
select *
from 訂單資料
where 送貨日期 is null and getdate()>要貨日期