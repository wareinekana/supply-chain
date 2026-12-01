
    
    

select
    entrepot_id as unique_field,
    count(*) as n_records

from SUPPLY_CHAIN_DB.ANALYTICS.dim_entrepots
where entrepot_id is not null
group by entrepot_id
having count(*) > 1


