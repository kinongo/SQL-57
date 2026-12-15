--like運算子(模糊查詢)
--%:代表0~n個任意字元(相當於access的*)
--_:代表個任意1個字元(相當於access的?)

--[]:放在中括號裡的任一個字
--^:有點像not


--篩選條件是公司名稱有「山山」
select *
from 客戶
where 公司名稱 like '%山山%'


--查在屏東的客戶
select *
from 客戶
where 地址 like '%屏東%'


--地址是屏東開頭
select *
from 客戶
where 地址 like '屏東%'


--查不到資料
select *
from 客戶
where 公司名稱 like '_山山%'


select *
from 訂單資料
where 收貨人 like '陳%'  or  收貨人 like '林%'   or  收貨人 like '王%'
  or  收貨人 like '李%'  or  收貨人 like '劉%'


select *
from 訂單資料
where 收貨人 like '[陳林王李劉]%'



select *
from 訂單資料
where 收貨人 not like '陳%'  and  收貨人 not like '林%'   and  收貨人 not like '王%'
  and  收貨人 not like '李%'  and  收貨人 not like '劉%'

select *
from 訂單資料
where 收貨人 like '[^陳林王李劉]%'

---------------------------------------------------
--between...and...
--產品訂價介於10~20元的資料
select *
from 產品資料
where 訂價>=10 and 訂價<=20


select *
from 產品資料
where 訂價 between 10 and 20


select *
from 訂單資料
where 訂單日期 between '1996/7/1' and '1996/7/31'
----------------------------------------------------
--in
select *
from 客戶
where 連絡人職稱='董事長' or 連絡人職稱='行銷專員'  or 連絡人職稱='業務'
  or 連絡人職稱='船務'  or 連絡人職稱='aaaa'


select *
from 客戶
where 連絡人職稱 in ('董事長','行銷專員','業務','船務','aaaa')


--找出所有在 1968(含)年以後出生且住在北平東路的男員工，並按照雇用日期遞增排序。
select *
from 員工
where 出生日期>='1968/01-1' and 地址 like '%北平東路%' and 性別=1 
order by 雇用日期








