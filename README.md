# TP1 – Squelette staging (dépôt SQL)

**Nom :** Abdramane Diallo

Ce dépôt contient le squelette SQL. Le script d'ingestion est dans le dépôt `m1-ingest` : https://github.com/AbdramaneDiallo777/m1-ingest

## API choisie

- Vélib' Métropole : https://velib-metropole-opendata.smovengo.cloud/opendata/Velib_Metropole/station_status.json
- La liste des stations est sous `data.stations`.
- Le champ qui identifie une station est `station_id`.

## Appliquer le squelette

Ouvrir `sql/001_init_staging.sql` dans SQL Developer, sur la connexion `oracle-free-staging`, puis exécuter avec F5. Résultat : `Table VELIB_RAW créé(e).`

## Frontières du schéma

| Connexion | Requête | Résultat |
|---|---|---|
| oracle-free-staging | `SELECT count(*) FROM velib_raw;` | 0 |
| oracle-free-admin | `SELECT count(*) FROM staging.velib_raw;` | 0 |
| oracle-free-integration | `SELECT count(*) FROM staging.velib_raw;` | ORA-00942 : table ou vue inexistante |

La table existe, mais `integration` n'a reçu aucun droit dessus.
