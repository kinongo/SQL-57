--資料統計
--聚合函數

--count():計算筆數(不會計入null值)
select count(員工編號)  as 員工人數
from 員工


select count(訂單號碼) as 訂單數量
from 訂單資料


select count(送貨日期) as 已送貨訂單數量
from 訂單資料

--sum()
select sum(庫存量) as 庫存總量
from 產品資料

select *, 單價*數量*(1-折扣) as 小計
from 訂單明細


--歷年的營業總額四拾五入到整數位
select round( sum(單價*數量*(1-折扣)) , 0)  as 歷年的營業總額
from 訂單明細

--1996年
--select round( sum(單價*數量*(1-折扣)) , 0)  --as 1997年的營業總額
--from 訂單明細
--where 訂單日期 between '1997/1/1' and  '1997/12/31'  目前沒辦法抓到訂單日期

--依產品
select round( sum(單價*數量*(1-折扣)) , 0)  as 第45號產品的歷年營業總額
from 訂單明細
where 產品編號=45

--依訂單
select round( sum(單價*數量*(1-折扣)) , 0)  as '10255號訂單營業總額'
from 訂單明細
where 訂單號碼=10255


--avg()
select avg(訂價) as 訂價平均
from 產品資料


--max()
select max(訂價) as 最高訂價
from 產品資料


--min()
select min(訂價) as 最低訂價
from 產品資料


select count(產品編號) as 產品數量, sum(訂價) as 訂價總和,avg(訂價) as 平均訂價, max(訂價) as 最高訂價, min(訂價) as 最低訂價
from 產品資料

---------------------------------------------------------------------
--group by 子句
--有分組的統計

--依產品類別
select 類別編號 , count(產品編號) as 產品數量, sum(訂價) as 訂價總和,avg(訂價) as 平均訂價, max(訂價) as 最高訂價, min(訂價) as 最低訂價
from 產品資料
group by 類別編號


select count(產品編號) as 產品數量, sum(訂價) as 訂價總和,avg(訂價) as 平均訂價, max(訂價) as 最高訂價, min(訂價) as 最低訂價
from 產品資料


select distinct 類別編號 
from 產品資料


select 類別編號 
from 產品資料
group by 類別編號

select 類別編號 , count(產品編號) as 產品數量, sum(訂價) as 訂價總和,avg(訂價) as 平均訂價, max(訂價) as 最高訂價, min(訂價) as 最低訂價
from 產品資料
group by 類別編號


select 供應商編號 , count(產品編號) as 產品數量, sum(訂價) as 訂價總和,avg(訂價) as 平均訂價, max(訂價) as 最高訂價, min(訂價) as 最低訂價
from 產品資料
group by 供應商編號



select 產品編號,sum(數量) as 銷售總量, round( sum(單價*數量*(1-折扣)) , 0) as 銷售總額
from 訂單明細
group by 產品編號
order by 銷售總額 desc, 銷售總量 desc











