-- Table des stations rejetees par les regles de qualite. On ne jette rien.
CREATE TABLE velib_rejets (
  id           NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  source       VARCHAR2(100) NOT NULL,
  external_id  VARCHAR2(200),
  rejected_at  TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
  run_id       VARCHAR2(100) NOT NULL,
  reason       VARCHAR2(500) NOT NULL,
  payload      JSON NOT NULL,
  payload_hash VARCHAR2(64) NOT NULL,
  CONSTRAINT uq_velib_rejets UNIQUE (source, payload_hash)
);

COMMENT ON COLUMN velib_rejets.id IS 'Identifiant technique de la ligne';
COMMENT ON COLUMN velib_rejets.source IS 'Nom de l''API : velib';
COMMENT ON COLUMN velib_rejets.external_id IS 'station_id si present, sinon vide';
COMMENT ON COLUMN velib_rejets.rejected_at IS 'Moment du rejet, rempli par la base';
COMMENT ON COLUMN velib_rejets.run_id IS 'Identifiant de l''execution du script';
COMMENT ON COLUMN velib_rejets.reason IS 'Regle(s) non respectee(s), separees par un point-virgule';
COMMENT ON COLUMN velib_rejets.payload IS 'Station telle que renvoyee par l''API';
COMMENT ON COLUMN velib_rejets.payload_hash IS 'SHA-256 du payload, pour ne pas rejeter deux fois le meme objet';