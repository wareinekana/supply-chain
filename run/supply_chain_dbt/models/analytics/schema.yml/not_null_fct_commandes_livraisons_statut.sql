
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select statut
from SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
where statut is null



  
  
      
    ) dbt_internal_test