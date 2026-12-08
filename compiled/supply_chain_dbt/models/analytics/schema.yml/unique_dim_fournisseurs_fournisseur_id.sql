
    
    

select
    fournisseur_id as unique_field,
    count(*) as n_records

from SUPPLY_CHAIN_DB.ANALYTICS.dim_fournisseurs
where fournisseur_id is not null
group by fournisseur_id
having count(*) > 1


