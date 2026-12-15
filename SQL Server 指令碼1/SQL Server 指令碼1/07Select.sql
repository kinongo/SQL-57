--group by

select distinct 職稱
from 員工



select 職稱
from 員工
group by 職稱
------------------------------------------

select *
from 訂單資料


--統計每一天的訂單數量
select 訂單日期,      count(*) as 訂單數量
from 訂單資料
group by 訂單日期


--統計每一年的訂單數量
select year(訂單日期) as 年度, count(*) as 訂單數量
from 訂單資料
group by year(訂單日期)
order by 年度 desc


--統計每個客戶下單數量
SELECT 客戶編號, count(*) as 下單數量
FROM 訂單資料
GROUP BY 客戶編號
ORDER BY 下單數量 DESC

   
--統計每位員工處理訂單數量
SELECT 員工編號, count(*) as 處理訂單數量
FROM 訂單資料
GROUP BY 員工編號
ORDER BY 處理訂單數量 DESC


--統計每種送貨方式的訂單數量
SELECT 送貨方式, count(*) as 訂單數量
FROM 訂單資料
GROUP BY 送貨方式
ORDER BY 訂單數量 DESC

--統計1997年每位員工處理訂單數量
select 員工編號, count(*) as 訂單數量
from 訂單資料
where year(訂單日期)=1997
group by 員工編號
order by 訂單數量 desc


--統計各年度每種送貨方式的訂單數量
select year(訂單日期) as 年度,送貨方式, count(*) as 訂單數量
from 訂單資料
group by  year(訂單日期),送貨方式
order by 年度 desc, 送貨方式




--找出前10名的銷售熱門商品(營業額)


select top 10 with ties 產品編號 ,round(sum(單價*數量*(1-折扣)),0) as 營業額
from 訂單明細
group by 產品編號
order by 營業額 desc






--找出前10名的銷售熱門商品(量最多)
select top 10 with ties 產品編號 ,sum(數量) as 總量
from 訂單明細
group by 產品編號
order by 總量 desc




select top 6 with ties * 
from 產品資料
order by 庫存量 desc




select  供應商編號, count(*) as 供應產品
from 產品資料
group by 供應商編號


--cast()資料轉型
select  類別編號, cast(count(*) as varchar)+'種' as 產品類別數量
from 產品資料
group by 類別編號


------

--撰寫順序
--select
--from
--where
--group by
--having
--order by


--執行順序
--from
--where
--group by
--having
--select
--order by