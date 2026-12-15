--用在統計表上

--各類別的產品數
select p.類別編號, pt.類別名稱  , Count(*) as 產品數, pt.說明
from 產品資料 as p inner join 產品類別 as pt on p.類別編號=pt.類別編號
group by p.類別編號,pt.類別名稱,pt.說明


--各供應商提供的產品數
select p.供應商編號, s.供應商,s.連絡人+s.連絡人職稱 as 連絡人,s.電話,count(*) as 提供產品數
from 產品資料 as p inner join 供應商 as s on p.供應商編號=s.供應商編號
group by p.供應商編號, s.供應商,s.連絡人+s.連絡人職稱,s.電話


--員工處理訂單的數量
SELECT E.員工編號, E.姓名, E.職稱, DATEDIFF(YEAR, E.雇用日期, GETDATE()) AS 年資, COUNT(*) AS 處理訂單數量
FROM 員工 AS E
INNER JOIN 訂單資料 AS O ON E.員工編號 = O.員工編號
GROUP BY E.員工編號, E.姓名, E.職稱, E.雇用日期 --!important
ORDER BY COUNT(*) DESC


SELECT C.客戶編號, C.公司名稱, ROUND(SUM(單價*數量*(1-折扣)),2) AS 客戶採購總額
FROM 訂單明細 AS OD
INNER JOIN 訂單資料 AS O ON OD.訂單號碼=O.訂單號碼
INNER JOIN 客戶 AS C ON O.客戶編號=C.客戶編號
GROUP BY C.客戶編號, C.公司名稱
ORDER BY 客戶採購總額 DESC


--客戶龍虎榜 TOP 10
SELECT TOP 10 WITH TIES C.客戶編號, C.公司名稱, ROUND(SUM(單價*數量*(1-折扣)),2) AS 客戶採購總額
FROM 訂單明細 AS OD
INNER JOIN 訂單資料 AS O ON OD.訂單號碼=O.訂單號碼
INNER JOIN 客戶 AS C ON O.客戶編號=C.客戶編號
GROUP BY C.客戶編號, C.公司名稱
ORDER BY 客戶採購總額 DESC


--熱門商品 TOP 10
SELECT TOP 10 WITH TIES P.產品, ROUND(SUM(單價*數量*(1-折扣)),2) AS 各產品銷售總額
FROM 訂單明細 AS OD
INNER JOIN 產品資料 AS P ON OD.產品編號=P.產品編號
GROUP BY P.產品
ORDER BY 各產品銷售總額 DESC

