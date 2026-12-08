
    
    

with all_values as (

    select
        est_livre_a_temps as value_field,
        count(*) as n_records

    from SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
    group by est_livre_a_temps

)

select *
from all_values
where value_field not in (
    '0','1'
)


