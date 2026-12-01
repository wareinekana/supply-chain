SELECT
    log_id,
    commande_id,
    temperature_conteneur_c,
    humidite_pct
FROM SUPPLY_CHAIN_DB.RAW.logs_transport_iot
WHERE humidite_pct < 0
   OR humidite_pct > 100
   OR temperature_conteneur_c < -40
   OR temperature_conteneur_c > 60