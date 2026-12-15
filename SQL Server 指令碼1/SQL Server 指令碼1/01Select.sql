--查詢 select
--SQL DML
--Select
--Insert
--Update
--Delete
------------------------
--基查詢式
--語法結構
--select 欄位1,欄位2,欄位3...,欄位n
--from 資料表

--在某個資料表中選取特定欄位
select 員工編號,姓名,職稱,性別, 出生日期,雇用日期,地址,區域號碼,電話號碼,內部分機號碼
from 員工


--字串運算及取別名
select 員工編號,姓名,職稱,性別, 出生日期 as 生日,雇用日期,
區域號碼+地址 as 地址,電話號碼+'分機'+內部分機號碼 as 聯絡電話
from 員工



--數值運算
select *, 單價*數量*(1-折扣) as 小計
from 訂單明細



--日期運算
select 員工編號,姓名,職稱,性別, 出生日期,雇用日期,
 datediff(year ,出生日期 , getdate() ) as 年齡,
 datediff(year ,雇用日期 , getdate() ) as 年資,
 datediff(year ,出生日期 , 雇用日期 ) as 到職年齡
from 員工


--datediff( 單位 ,起始日 , 結束日 )