--select 欄位1,欄位2,欄位3...,欄位n
--from 資料表


--子句
--distinct 移除重複資料值
--(查詢哪些客戶下過訂單)
select distinct 客戶編號
from 訂單資料


select * from 客戶
---------------------------
--查詢哪些產品有被買過
select distinct 產品編號
from 訂單明細


select * from 產品資料


--查詢哪些員工有處理過訂單
select distinct 員工編號
from 訂單資料

select * from 員工

----------------------------------
--top 子句
--top n 取前n筆資料
select top 10 *
from 訂單資料


--取前百分之n的資料
select top 10 percent *
from 訂單資料


--使用情境:top子句的使用通查是查詢排序過的資料


--order by 子句(排序用)
--依產品編號遞增排序
select distinct 產品編號
from 訂單明細
order by 產品編號

--依單價遞增排序
select * 
from 訂單明細
order by 單價

--依單價遞減排序
select * 
from 訂單明細
order by 單價 desc

--先依單價遞減排序,若單價相同者再依數量遞增排序
select * 
from 訂單明細
order by 單價 desc, 數量


--top的使用情境
--查詢出 銷售總額 最高的前10個產品

select *
from 訂單資料

select top 10 訂單號碼, round( sum(  單價*數量*(1-折扣) ),2  ) as 總額
from 訂單明細
group by 訂單號碼
order by 總額 desc


select top 10  產品編號, round( sum(  單價*數量*(1-折扣) ),2  ) as 總額
from 訂單明細
group by 產品編號
order by 總額 desc
