
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        statut as value_field,
        count(*) as n_records

    from SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
    group by statut

)

select *
from all_values
where value_field not in (
    'En préparation','En transit','En cours','Expédiée','Livrée','Annulée','Retardée'
)



  
  
      
    ) dbt_internal_test