--合併查詢

select *
from 訂單資料


select *
from 客戶
where 客戶編號='VINET'

--inner join (內部合併查詢)
select 訂單資料.訂單號碼,訂單資料.客戶編號, 客戶.公司名稱,客戶.連絡人,客戶.連絡人職稱,
訂單資料.員工編號,訂單資料.訂單日期,訂單資料.要貨日期,訂單資料.送貨日期,訂單資料.送貨方式,
訂單資料.運費,訂單資料.收貨人,訂單資料.送貨地址,訂單資料.送貨郵遞區號
from 訂單資料  inner join 客戶 on 訂單資料.客戶編號=客戶.客戶編號


--別名的作用
select o.訂單號碼,o.客戶編號, c.公司名稱,c.連絡人,c.連絡人職稱,
o.員工編號,o.訂單日期,o.要貨日期,o.送貨日期,o.送貨方式,
o.運費,o.收貨人,o.送貨地址,o.送貨郵遞區號
from 訂單資料 as o  inner join 客戶 as c on o.客戶編號=c.客戶編號


--把所有資料表合併

select  *
from 訂單明細 as od 
inner join 產品資料 as p on od.產品編號=p.產品編號
inner join 供應商 as s on p.供應商編號=s.供應商編號
inner join 產品類別 as pt on p.類別編號=pt.類別編號
inner join 訂單資料 as o on od.訂單號碼=o.訂單號碼
inner join 客戶 as c on o.客戶編號=c.客戶編號
inner join 員工 as e on o.員工編號=e.員工編號
inner join 貨運公司 as cp on o.送貨方式=cp.貨運公司編號
--where
--group by
--having
--order by
--offset 2 rows 
--fetch next 10 rows only


-----------------------------
--使用設計畫面建立查詢


SELECT          貨運公司.貨運公司名稱, 客戶.客戶編號, 客戶.連絡人 AS 客戶連絡人, 產品資料.產品, 產品資料.圖片, 
                            產品類別.類別名稱, 訂單明細.產品編號, 訂單明細.單價, 供應商.供應商, 供應商.連絡人 AS 供應商絡人, 
                            供應商.連絡人職稱
FROM              訂單資料 INNER JOIN
                            客戶 ON 訂單資料.客戶編號 = 客戶.客戶編號 INNER JOIN
                            訂單明細 ON 訂單資料.訂單號碼 = 訂單明細.訂單號碼 INNER JOIN
                            員工 ON 訂單資料.員工編號 = 員工.員工編號 INNER JOIN
                            產品資料 ON 訂單明細.產品編號 = 產品資料.產品編號 INNER JOIN
                            供應商 ON 產品資料.供應商編號 = 供應商.供應商編號 INNER JOIN
                            產品類別 ON 產品資料.類別編號 = 產品類別.類別編號 INNER JOIN
                            貨運公司 ON 訂單資料.送貨方式 = 貨運公司.貨運公司編號
