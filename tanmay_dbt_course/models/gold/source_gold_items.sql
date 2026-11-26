with dedup_query as (

select *, 
ROW_NUMBER() OVER (PARTITION BY id order by update_date desc) as dedup_id
 from {{source("source","items")}}
 )
 select id,item_name,category,update_date
from dedup_query
where dedup_id = 1