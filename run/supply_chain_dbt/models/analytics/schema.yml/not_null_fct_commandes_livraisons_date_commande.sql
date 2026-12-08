
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select date_commande
from SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
where date_commande is null



  
  
      
    ) dbt_internal_test