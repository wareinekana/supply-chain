
  
    

create or replace transient table SUPPLY_CHAIN_DB.ANALYTICS.dim_calenda
    

    
    
    
    
    as (

WITH date_spine AS (
    SELECT 
        DATEADD(DAY, SEQ4(), '2024-01-01'::DATE) AS date_jour
    FROM TABLE(GENERATOR(ROWCOUNT => 1461)) -- 4 années complètes (2024 à 2027)
)

SELECT
    date_jour,
    YEAR(date_jour) AS annee,
    MONTH(date_jour) AS mois_num,
    TO_CHAR(date_jour, 'YYYY-MM') AS annee_mois,
    CASE MONTH(date_jour)
        WHEN 1 THEN 'Janv.' WHEN 2 THEN 'Févr.' WHEN 3 THEN 'Mars'
        WHEN 4 THEN 'Avr.'  WHEN 5 THEN 'Mai'   WHEN 6 THEN 'Juin'
        WHEN 7 THEN 'Juil.' WHEN 8 THEN 'Août'  WHEN 9 THEN 'Sept.'
        WHEN 10 THEN 'Oct.' WHEN 11 THEN 'Nov.' WHEN 12 THEN 'Déc.'
    END AS mois_nom,
    'T' || QUARTER(date_jour) AS trimestre,
    WEEKOFYEAR(date_jour) AS semaine_iso
FROM date_spine
    )
;


  