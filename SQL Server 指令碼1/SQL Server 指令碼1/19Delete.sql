--刪除資料
--Delete
--Delete一次只能對一個資料表做
--但可以一次刪除1~N筆資料

select * from 貨運公司


delete from 貨運公司
where 貨運公司編號=12



delete from 員工
where 員工編號 in (select 員工編號 from 訂單資料
group by 員工編號
having count(*)>=100)


delete from 員工
from 員工 as e left outer join 訂單資料 as o
on e.員工編號=o.員工編號
where o.訂單號碼 is null


------------------------


delete from 貨運公司
where 貨運公司編號=6