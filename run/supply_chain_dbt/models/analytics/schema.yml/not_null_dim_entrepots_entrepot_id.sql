
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select entrepot_id
from SUPPLY_CHAIN_DB.ANALYTICS.dim_entrepots
where entrepot_id is null



  
  
      
    ) dbt_internal_test