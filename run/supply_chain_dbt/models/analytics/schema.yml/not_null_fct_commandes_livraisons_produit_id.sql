
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select produit_id
from SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
where produit_id is null



  
  
      
    ) dbt_internal_test