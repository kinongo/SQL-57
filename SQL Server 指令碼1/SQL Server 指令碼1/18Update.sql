--更新資料
--update一次只能對一個資料表做
--但可以一次更新1~N筆資料
--update [tableName] set colName=values, colName=values,colName=values,......


update 貨運公司
set 電話='07-7777777', 貨運公司名稱='天天天天天貨運'
where 貨運公司編號=10

--update tStudents
--set fName='陳小小', fEmail='test123@abc.com', fScore=70
--where fStuId='112'


select * from 客戶

update 客戶
set 連絡人='張小姐',連絡人職稱='業務助理',郵遞區號='80632'
where 客戶編號='KPPTR'

-----------------------------------------------------------

select * from 員工
select * from 訂單資料

--把處理過100張(含)以上訂單的員工,附註欄位加上「勤奮」兩字

update 員工
set 附註=附註+' ,勤奮'
where 員工編號 in (select 員工編號 from 訂單資料
group by 員工編號
having count(*)>=100)

Select 員工編號, COUNT(員工編號) from 訂單資料
group by 員工編號
ORDER BY 員工編號 ASC


--把從未處理過訂單的員工,附註欄位加上「涼缺」兩字


update 員工 --ME
set 附註=附註+' ,涼缺'
where 員工編號 NOT IN (select 員工編號 from 訂單資料
group by 員工編號)


update 員工
set 附註=附註+' ,涼缺'
from 員工 as e left outer join 訂單資料 as o
on e.員工編號=o.員工編號
where o.訂單號碼 is null
