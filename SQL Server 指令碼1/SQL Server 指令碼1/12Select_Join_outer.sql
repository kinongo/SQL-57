--合併查詢


select distinct e.*
from 訂單資料 as o inner join 員工 as e on o.員工編號=e.員工編號


select distinct e.*
from 員工 as e inner join 訂單資料 as o on o.員工編號=e.員工編號

--outer join (外部合併)
--查哪些員工從未處理訂單
select e.*
from 員工 as e left outer join 訂單資料 as o on o.員工編號=e.員工編號
where o.訂單號碼 is null

--查哪一些產品沒被買過
select  p.*
from 訂單明細 as od  right outer join   產品資料 as p on od.產品編號=p.產品編號
where od.訂單號碼 is null


--查哪一些供應商從未提供產品
select s.*
from 產品資料 as p right join  供應商 as s  on p.供應商編號=s.供應商編號
where p.產品編號 is null


--查哪一些客戶從未下過訂單
select c.*
from 訂單資料 as o right join 客戶 as c on o.客戶編號=c.客戶編號
where o.訂單號碼 is null
