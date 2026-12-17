-- A lancer depuis la connexion oracle-free-mart.
-- Question : combien de velos disponibles en moyenne par jour, sur les stations en service ?
-- Une station en service = is_renting = 1.

-- 1. Retire les jours qui ne font plus partie du resultat.
DELETE FROM velib_dispo_jour
WHERE jour NOT IN (
  SELECT TRUNC(last_reported_at)
  FROM integration.velib_station_etat
  WHERE is_renting = 1
);

-- 2. Ajoute ou met a jour les jours calcules.
MERGE INTO velib_dispo_jour t
USING (
  SELECT TRUNC(last_reported_at)              AS jour,
         ROUND(AVG(num_bikes_available), 2)   AS velos_moyens,
         ROUND(AVG(num_docks_available), 2)   AS bornes_moyennes,
         COUNT(*)                             AS nb_lignes
  FROM integration.velib_station_etat
  WHERE is_renting = 1
  GROUP BY TRUNC(last_reported_at)
) s
ON (t.jour = s.jour)
WHEN MATCHED THEN UPDATE SET
  t.velos_moyens    = s.velos_moyens,
  t.bornes_moyennes = s.bornes_moyennes,
  t.nb_lignes       = s.nb_lignes
  WHERE t.velos_moyens    <> s.velos_moyens
     OR t.bornes_moyennes <> s.bornes_moyennes
     OR t.nb_lignes       <> s.nb_lignes
WHEN NOT MATCHED THEN INSERT (jour, velos_moyens, bornes_moyennes, nb_lignes)
VALUES (s.jour, s.velos_moyens, s.bornes_moyennes, s.nb_lignes);

COMMIT;