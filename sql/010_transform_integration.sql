-- A lancer depuis la connexion oracle-free-integration.
-- Garde la derniere version de chaque releve (station_id + last_reported) et l'ecrit dans integration.
MERGE INTO velib_station_etat t
USING (
  SELECT station_id, last_reported_at, station_code, num_bikes_available,
         num_docks_available, is_installed, is_renting, is_returning, ingested_at, run_id
  FROM (
    SELECT TO_NUMBER(r.external_id) AS station_id,
           TIMESTAMP '1970-01-01 00:00:00'
             + NUMTODSINTERVAL(JSON_VALUE(r.payload, '$.last_reported' RETURNING NUMBER), 'SECOND')
             AS last_reported_at,
           JSON_VALUE(r.payload, '$.stationCode') AS station_code,
           JSON_VALUE(r.payload, '$.num_bikes_available' RETURNING NUMBER) AS num_bikes_available,
           JSON_VALUE(r.payload, '$.num_docks_available' RETURNING NUMBER) AS num_docks_available,
           JSON_VALUE(r.payload, '$.is_installed' RETURNING NUMBER) AS is_installed,
           JSON_VALUE(r.payload, '$.is_renting' RETURNING NUMBER) AS is_renting,
           JSON_VALUE(r.payload, '$.is_returning' RETURNING NUMBER) AS is_returning,
           r.ingested_at,
           r.run_id,
           ROW_NUMBER() OVER (
             PARTITION BY r.external_id, JSON_VALUE(r.payload, '$.last_reported')
             ORDER BY r.ingested_at DESC, r.id DESC
           ) AS rang
    FROM staging.velib_raw r
  )
  WHERE rang = 1
) s
ON (t.station_id = s.station_id AND t.last_reported_at = s.last_reported_at)
WHEN MATCHED THEN UPDATE SET
  t.station_code        = s.station_code,
  t.num_bikes_available = s.num_bikes_available,
  t.num_docks_available = s.num_docks_available,
  t.is_installed        = s.is_installed,
  t.is_renting          = s.is_renting,
  t.is_returning        = s.is_returning,
  t.ingested_at         = s.ingested_at,
  t.run_id              = s.run_id
  WHERE DECODE(t.station_code, s.station_code, 0, 1) = 1
     OR DECODE(t.num_bikes_available, s.num_bikes_available, 0, 1) = 1
     OR DECODE(t.num_docks_available, s.num_docks_available, 0, 1) = 1
     OR DECODE(t.is_installed, s.is_installed, 0, 1) = 1
     OR DECODE(t.is_renting, s.is_renting, 0, 1) = 1
     OR DECODE(t.is_returning, s.is_returning, 0, 1) = 1
WHEN NOT MATCHED THEN INSERT
  (station_id, last_reported_at, station_code, num_bikes_available, num_docks_available,
   is_installed, is_renting, is_returning, ingested_at, run_id)
VALUES
  (s.station_id, s.last_reported_at, s.station_code, s.num_bikes_available, s.num_docks_available,
   s.is_installed, s.is_renting, s.is_returning, s.ingested_at, s.run_id);

COMMIT;