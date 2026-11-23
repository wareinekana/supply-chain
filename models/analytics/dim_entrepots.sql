SELECT
    entrepot_id,
    ville,
    region,
    capacite_palettes,
    latitude,
    longitude
FROM {{ source('raw_supply_chain', 'entrepots') }}