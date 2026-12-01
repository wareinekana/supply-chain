
  
    

create or replace transient table SUPPLY_CHAIN_DB.ANALYTICS.fct_commandes_livraisons
    
    
    
    
    

    as (WITH iot_par_commande AS (
    SELECT
        commande_id,
        MAX(transporteur) AS transporteur,
        SUM(cout_transport_eur) AS cout_transport_total,
        SUM(distance_km) AS distance_totale_km,
        MAX(retard_minutes) AS retard_max_minutes,
        AVG(temperature_conteneur_c) AS temperature_moyenne_c,
        AVG(humidite_pct) AS humidite_moyenne_pct,
        COUNT_IF(incident_type IS NOT NULL AND incident_type != 'Aucun') AS nb_incidents_iot
    FROM SUPPLY_CHAIN_DB.RAW.logs_transport_iot
    GROUP BY commande_id
)

SELECT
    c.commande_id,
    c.date_commande,
    c.date_livraison_prevue,
    c.date_livraison_reelle,
    c.entrepot_id,
    c.produit_id,
    p.fournisseur_id,
    c.quantite,
    c.remise_pct,
    c.canal_vente,
    c.client_segment,
    c.statut,
    ROUND(c.quantite * p.prix_unitaire * (1 - COALESCE(c.remise_pct, 0) / 100), 2) AS ca_net,
    ROUND(c.quantite * (p.prix_unitaire * (1 - COALESCE(c.remise_pct, 0) / 100) - p.cout_achat), 2) AS marge_brute,
    CASE 
        WHEN c.date_livraison_reelle IS NOT NULL AND c.date_livraison_reelle <= c.date_livraison_prevue THEN 1 
        ELSE 0 
    END AS est_livre_a_temps,
    DATEDIFF('day', c.date_commande, c.date_livraison_reelle) AS delai_livraison_jours,
    COALESCE(iot.transporteur, 'Non renseigné') AS transporteur,
    COALESCE(iot.cout_transport_total, 0) AS cout_transport_eur,
    COALESCE(iot.distance_totale_km, 0) AS distance_km,
    COALESCE(iot.retard_max_minutes, 0) AS retard_minutes,
    iot.temperature_moyenne_c,
    iot.humidite_moyenne_pct,
    COALESCE(iot.nb_incidents_iot, 0) AS nb_incidents_iot
FROM SUPPLY_CHAIN_DB.RAW.commandes c
LEFT JOIN SUPPLY_CHAIN_DB.RAW.produits p
    ON c.produit_id = p.produit_id
LEFT JOIN iot_par_commande iot
    ON c.commande_id = iot.commande_id
    )
;


  