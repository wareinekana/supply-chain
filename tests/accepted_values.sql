- name: statut
        tests:
          - not_null
          - accepted_values:
              arguments:
                values: ['En cours', 'Expédiée', 'Livrée', 'Annulée', 'Retardée']