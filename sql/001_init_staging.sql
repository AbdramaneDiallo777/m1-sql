-- Table brute des stations Velib. Une ligne = une station, telle que l'API la renvoie.
CREATE TABLE velib_raw (
  id           NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, -- identifiant technique de la ligne
  source       VARCHAR2(100)  NOT NULL, -- nom de l'API : 'velib'
  endpoint     VARCHAR2(500)  NOT NULL, -- URL appelee, sans cle ni secret
  external_id  VARCHAR2(200)  NOT NULL, -- station_id de la station dans l'API
  ingested_at  TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL, -- arrivee chez nous, rempli par la base
  run_id       VARCHAR2(100)  NOT NULL, -- identifiant de l'execution du script
  payload      JSON           NOT NULL, -- la station telle que l'API l'a renvoyee, sans transformation
  payload_hash VARCHAR2(64)   NOT NULL, -- SHA-256 du payload, pour detecter les doublons
  CONSTRAINT uq_velib_raw UNIQUE (source, external_id, payload_hash)
);