--order by 的子句 offset
--offset 的子句 fetch next
--用途:取資料集合中特定的幾筆資料

--order by 
select top 11 with ties *
from 產品資料
order by 訂價 desc


--排除掉最貴的前10個產品資料
select *
from 產品資料
order by 訂價 desc
offset 10 rows

--取得指定的筆數(例如取第11~20筆資料)
select *
from 產品資料
order by 訂價 desc
offset 10 rows
fetch next 10 rows only



select *
from 產品資料
order by 訂價 desc
offset 0 rows
fetch next 10 rows only