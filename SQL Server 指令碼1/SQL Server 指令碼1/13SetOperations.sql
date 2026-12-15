--Set Operations 集合運算
--使用情境:通常是找資料表間沒有關聯的狀態下(子查詢內不可使用排序)

--聯集：Union
select 員工編號 
from 員工
union
select  員工編號
from 訂單資料


--交集：Intersection
--查哪些員工處理過訂單
select 員工編號 
from 員工
Intersect
select  員工編號
from 訂單資料

--差集：Difference 
--從未處理過訂單的員工
select 員工編號 
from 員工
except
select  員工編號
from 訂單資料


select  員工編號
from 訂單資料
except
select 員工編號 
from 員工


--哪些客戶從未下過訂單
select 客戶編號
from 客戶
except
select  客戶編號
from 訂單資料


--用子查詢把客戶資料撈出來
select * 
from 客戶 
where 客戶編號 in (select 客戶編號
from 客戶
except
select  客戶編號
from 訂單資料
)
