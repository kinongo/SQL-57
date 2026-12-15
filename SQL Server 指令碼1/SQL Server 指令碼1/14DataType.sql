--資料型態與轉換函數

--再談資料型態
--cast( data as dataType )  簡單轉型
select 供應商編號, cast( count(*) as varchar )  +'種'  as 提供產品的數量
from 產品資料
group by 供應商編號


select 訂單號碼,訂單日期,要貨日期,  iif(送貨日期 is null  , '尚未出貨'  , cast(送貨日期 as varchar)   )  as  送貨日期
from 訂單資料

--convert() 轉型並帶格式
--convert( dataType  , data  [, style_code ])
select 訂單號碼,訂單日期,要貨日期,  iif(送貨日期 is null  , '尚未出貨'  , convert(varchar,送貨日期,121)   )  as  送貨日期
from 訂單資料 --ODBC canonical (24 hour clock) yyyy-mm-dd hh:mi:ss.mmm


select 訂單號碼,訂單日期,要貨日期,  iif(送貨日期 is null  , '尚未出貨'  , convert(varchar,送貨日期,120)   )  as  送貨日期
from 訂單資料 --ODBC canonical (24 hour clock) 	yyyy-mm-dd hh:mi:ss


select 訂單號碼,訂單日期,要貨日期,  iif(送貨日期 is null  , '尚未出貨'  , convert(varchar,送貨日期,111)   )  as  送貨日期
from 訂單資料 -- Japan yyyy/mm/dd


select 訂單號碼,訂單日期,要貨日期,  iif(送貨日期 is null  , '尚未出貨'  , convert(varchar,送貨日期,101)   )  as  送貨日期
from 訂單資料 -- US mm/dd/yyyy


select 訂單號碼,訂單日期,要貨日期,  iif(送貨日期 is null  , '尚未出貨'  , convert(varchar,送貨日期,110)   )  as  送貨日期
from 訂單資料 -- US mm-dd-yyyy