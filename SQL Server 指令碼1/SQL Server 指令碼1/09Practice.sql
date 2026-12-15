--課堂練習一

--在【員工】資料表中找出所有女員工的資料記錄。
SELECT *
FROM 員工
WHERE 性別 = 0


--在【員工】資料表中找出所有在 1968 年(含)以後出生的資料記錄。
SELECT *
FROM 員工
WHERE YEAR(出生日期) >= 1968


--在【訂貨主檔】資料表找出送貨的城市為台北市及高雄市的資料記錄。
SELECT *
FROM 訂單資料
WHERE 送貨地址 LIKE '%[台臺]北市%' OR 送貨地址 LIKE '%高雄市%' --[台臺]


--在【產品資料】資料表中找出庫存量最多的前 6 名資料記錄。
SELECT TOP 6 WITH TIES 庫存量, 產品編號
FROM 產品資料
ORDER BY 庫存量 DESC


--在【訂貨明細】資料表找出訂單號碼 10847 共包含哪些產品。
SELECT 產品編號
FROM 訂單明細
WHERE 訂單號碼 = 10847


--在【訂貨明細】資料表找出訂單中包含超過 5 種產品的資料記錄。
SELECT 訂單號碼, COUNT(DISTINCT 產品編號) AS 產品種類數
FROM 訂單明細
GROUP BY 訂單號碼
HAVING COUNT(DISTINCT 產品編號) > 5;


--計算【產品資料】資料表中類別號為 2 的產品資料平均單價。
SELECT AVG(訂價) AS 平均單價
FROM 產品資料
WHERE 類別編號 = 2


--在【產品資料】資料表中找出庫存量小於安全存量，且尚未進行採購的產品資料記錄。
SELECT *
FROM 產品資料
WHERE 庫存量 < 安全存量 AND 已訂購量 = 0 
-- AND 已下架 = 0


--在【客戶】資料表中找出公司名稱包含「川」、「生」、「捷」、「天」、「中」、
--「社」、「材」、「業」、「立」等字的資料記錄。
SELECT *
FROM 客戶
WHERE 公司名稱 LIKE '%[川生捷天中社材業立]%'


--在適當的資料表中找出訂購產品數量介於 20~30 件的資料記錄。
SELECT *
FROM 產品資料
WHERE 已訂購量 BETWEEN 20 AND 30
ORDER BY 已訂購量 DESC

SELECT * --THIS
FROM 訂單明細
WHERE 數量 BETWEEN 20 AND 30
ORDER BY 數量 DESC


--在【訂貨主檔】資料表中找出尚未有送貨日期的記錄資料。
SELECT *
FROM 訂單資料
WHERE 送貨日期 IS NULL


--在【訂貨明細】資料表中顯示出訂單號碼 10263 所有產品的價格小計。
SELECT *, 單價*數量*(1-折扣) as 小計
FROM 訂單明細
WHERE 訂單號碼 = 10263


--利用【產品資料】資料表資料，統計出每一個供應商各提供了幾樣產品。
SELECT 供應商編號, COUNT(DISTINCT 產品編號) AS 產品種類數
FROM 產品資料
GROUP BY 供應商編號

SELECT 供應商編號, COUNT(*) AS 產品種類數 --THIS IS OK
FROM 產品資料
GROUP BY 供應商編號


--利用【訂貨明細】資料表資料，統計出各項商品的平均單價
--與平均銷售數量，並僅列出平均銷售數量大於 10 的資料，
--且將資料依產品編號由小到大排序。
SELECT 產品編號, AVG(單價) AS 平均單價, AVG(數量) AS 平均銷售數量
FROM 訂單明細
GROUP BY 產品編號
HAVING AVG(數量) > 10
ORDER BY 產品編號 ASC