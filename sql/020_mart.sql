-- Table mart : une ligne = la reponse pour un jour.
CREATE TABLE velib_dispo_jour (
  jour            DATE NOT NULL,
  velos_moyens    NUMBER(8,2) NOT NULL,
  bornes_moyennes NUMBER(8,2) NOT NULL,
  nb_lignes       NUMBER NOT NULL,
  CONSTRAINT pk_velib_dispo_jour PRIMARY KEY (jour)
);

COMMENT ON COLUMN velib_dispo_jour.jour IS 'Jour concerne (UTC), cle de la reponse';
COMMENT ON COLUMN velib_dispo_jour.velos_moyens IS 'Moyenne des velos disponibles par releve ce jour-la';
COMMENT ON COLUMN velib_dispo_jour.bornes_moyennes IS 'Moyenne des bornes libres par releve ce jour-la';
COMMENT ON COLUMN velib_dispo_jour.nb_lignes IS 'Nombre de releves de integration utilises pour le calcul';