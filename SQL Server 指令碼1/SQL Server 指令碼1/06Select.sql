--group by
--練習:統計員工資料中每一種職稱各有多少人

select 職稱, count(*) as 人數
from 員工
group by 職稱



--練習:統計客戶資料中每一種職稱各有多少人
select 連絡人職稱, count(*) as 人數
from 客戶
group by 連絡人職稱


--練習:每張訂單包含幾種商品
select 訂單號碼, count(*) as 包含商品種類數
from 訂單明細
group by 訂單號碼


--練習:每張訂單的總金額
select 訂單號碼, round(sum(單價*數量*(1-折扣)   ),0) as 訂單總額
from 訂單明細
group by 訂單號碼


select 訂單號碼, round(sum(單價*數量*(1-折扣)   ),0) as 訂單總額, count(*) as 包含商品種類數
from 訂單明細
group by 訂單號碼