-- Table integration : une ligne = l'etat d'une station a un instant donne.
CREATE TABLE velib_station_etat (
  id                  NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  station_id          NUMBER NOT NULL,
  last_reported_at    TIMESTAMP NOT NULL,  station_code        VARCHAR2(50),
  num_bikes_available NUMBER(4) NOT NULL,
  num_docks_available NUMBER(4) NOT NULL,
  is_installed        NUMBER(1),
  is_renting          NUMBER(1),
  is_returning        NUMBER(1),
  ingested_at         TIMESTAMP WITH TIME ZONE NOT NULL,
  run_id              VARCHAR2(100) NOT NULL,
  CONSTRAINT uq_velib_station_etat UNIQUE (station_id, last_reported_at)
);

COMMENT ON COLUMN velib_station_etat.id IS 'Identifiant technique de la ligne';
COMMENT ON COLUMN velib_station_etat.station_id IS 'Cle metier (1/2) : numero de la station';
COMMENT ON COLUMN velib_station_etat.last_reported_at IS 'Cle metier (2/2) : moment du releve de la station, en UTC';COMMENT ON COLUMN velib_station_etat.station_code IS 'Code affiche de la station';
COMMENT ON COLUMN velib_station_etat.num_bikes_available IS 'Velos disponibles';
COMMENT ON COLUMN velib_station_etat.num_docks_available IS 'Bornes libres';
COMMENT ON COLUMN velib_station_etat.is_installed IS 'Station installee : 1 oui, 0 non';
COMMENT ON COLUMN velib_station_etat.is_renting IS 'Location possible : 1 oui, 0 non';
COMMENT ON COLUMN velib_station_etat.is_returning IS 'Retour possible : 1 oui, 0 non';
COMMENT ON COLUMN velib_station_etat.ingested_at IS 'Arrivee dans staging de la version retenue';
COMMENT ON COLUMN velib_station_etat.run_id IS 'Lancement du script qui a amene cette version';