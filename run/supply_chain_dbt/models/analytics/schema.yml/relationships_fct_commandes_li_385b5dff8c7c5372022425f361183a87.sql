
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select fournisseur_id as from_field
    from SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
    where fournisseur_id is not null
),

parent as (
    select fournisseur_id as to_field
    from SUPPLY_CHAIN_DB.ANALYTICS.dim_fournisseurs
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test