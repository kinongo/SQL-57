--子查詢(Sub Query)
--在Select查詢式裡又看到其他的Select查詢式

select 姓名,getdate(),datediff(year,出生日期,getdate()),'aaaa'
from (select * from 員工 where 員工編號='E0001') as 員工


select 姓名,getdate(),datediff(year,出生日期,getdate()),'aaaa', 
(select 出生日期 from 員工 where 員工編號=(select 員工編號 from 員工 where 姓名='張瑾雯')) as 生日
from 員工

-------------------------------------------------------------------
--查詢「大華城台北」這位客戶所下的「訂單資料」
select *
from 訂單資料
where 客戶編號 in (select 客戶編號
from 客戶
where 公司名稱='大華城台北')



--查詢客戶連絡人為「林小姐」所有下的「訂單資料」
select *
from 訂單資料
where 客戶編號  in (select 客戶編號
from 客戶
where 連絡人='林小姐')


--合併查詢寫法
select o.*
from 訂單資料 as o inner join  客戶 as c on o.客戶編號=c.客戶編號
where c.公司名稱='大華城台北'


select o.*
from 訂單資料 as o inner join  客戶 as c on o.客戶編號=c.客戶編號
where c.連絡人='林小姐'



--查詢「劉天王」這位員工處理過的所有「訂單資料」
select *
from 訂單資料
where 員工編號 in (select 員工編號
from 員工
where 姓名='劉天王')


--合併查詢寫法
select 訂單資料.*
from 訂單資料 inner join 員工 on 訂單資料.員工編號=員工.員工編號
where 員工.姓名='劉天王'


--請查詢哪些商品的單價大於全部商品的平均單價
SELECT *
FROM 產品資料
WHERE 訂價 > ( SELECT AVG(訂價) FROM 產品資料)


--------------------------
--哪些客戶買過豬肉 --DISTINCT
SELECT DISTINCT 客戶.公司名稱
FROM 訂單資料 INNER JOIN 客戶 ON 訂單資料.客戶編號 = 客戶.客戶編號
WHERE 訂單號碼 IN (SELECT 訂單號碼 FROM 訂單明細 WHERE 產品編號
IN(SELECT 產品編號 FROM 產品資料 WHERE 產品='豬肉'))

SELECT 公司名稱
FROM 客戶
WHERE 客戶編號 IN (SELECT DISTINCT 客戶編號 FROM 訂單資料
WHERE 訂單號碼 IN (SELECT 訂單號碼 FROM 訂單明細
WHERE 產品編號 IN(SELECT 產品編號 FROM 產品資料 WHERE 產品='豬肉')))

SELECT DISTINCT 客戶.*
FROM 客戶 INNER JOIN 訂單資料 ON 客戶.客戶編號 = 訂單資料.客戶編號
INNER JOIN 訂單明細 ON 訂單明細.訂單號碼 = 訂單資料.訂單號碼
INNER JOIN 產品資料 ON 產品資料.產品編號 = 訂單明細.產品編號
WHERE 產品資料.產品 = '豬肉'

