


--------------------------------------------------PARTIE 1-----------------------------------------------------
--------2)
CREATE TABLE PERSONNE 
(
  NUMPERS INT NOT NULL 
, NOMPERS VARCHAR2(30) 
, PNOMPERS VARCHAR2(30) 
, DATENAIS DATE 
, VILLE VARCHAR2(50) 
, REGION VARCHAR2(55) 
, PAYS VARCHAR2(55) 
);


ALTER TABLE PERSONNE ADD CONSTRAINT pk_personne PRIMARY KEY (numpers
);
------3)
CREATE TABLE PAYS
(
  CDPAYS CHAR(3) 
, NOMFR VARCHAR2(55) 
, NOMANG VARCHAR2(55) 
, CAPITALE VARCHAR2(30) 
, CONTINENT VARCHAR2(30) 
, NATIONALITE VARCHAR2(30) 
);


ALTER TABLE PAYS ADD CONSTRAINT pk_pays PRIMARY KEY (cdpays);
------4)
-- a)

SELECT DISTINCT p.pays
FROM PERSONNE p
LEFT JOIN PAYS pa ON p.pays = pa.nomang
WHERE pa.nomang IS NULL
ORDER BY p.pays;

--b)

UPDATE PAYS
SET nomfr = SUBSTR(nomfr, 1, LENGTH(nomfr) - 1)
WHERE SUBSTR(nomfr, -1, 1) = ' ';

UPDATE PAYS
SET nomang = SUBSTR(nomang, 1, LENGTH(nomang) - 1)
WHERE SUBSTR(nomang, -1, 1) = ' ';


/* D) Rectification des noms des pays non présents dans 'PAYS' par les noms anglais*/
UPDATE PERSONNE
SET pays = 'Viet nam'
WHERE pays = 'Vietnam';

UPDATE PERSONNE
SET pays = 'United States of America'
WHERE pays = 'United States';


UPDATE PERSONNE
SET pays = 'United Kingdom of Great Britain and Northern Ireland'
WHERE pays = 'United Kingdom';

UPDATE PERSONNE
SET pays = 'Korea (the Republic of)'
WHERE pays = 'South Korea';

UPDATE PERSONNE
SET pays = 'Viet Nam'
WHERE pays = 'Viet nam';

UPDATE PERSONNE
SET pays = 'Philippines'
WHERE pays = 'Philippines';

COMMIT;

--Ajout de la colonne cdPyas

ALTER TABLE PERSONNE ADD (cdPays CHAR(3));

--Remplissage de la colonne cdPays
UPDATE PERSONNE p
SET cdPays = (
    SELECT pa.cdPays
    FROM PAYS pa
    WHERE pa.nomang = p.pays
);

--Suppression de la colonne pays

ALTER TABLE PERSONNE DROP COLUMN pays;

ALTER TABLE PERSONNE ADD(
    CONSTRAINT FK_cdPays FOREIGN KEY(cdPays)
    REFERENCES PAYS(cdPays)
);

--Suppression du pays 'France' de la table Pays

DELETE FROM PAYS
WHERE nomfr = 'France';
/*Une erreur se produit car il y a une violation de l'intégrité référencielle, cette requête supprime le pays 'France'
pour lequel il existe des 'cdPays' dans la table 'PERSONNE'. Il faudrait ici DELETE ON CASCADE*/


/**** e)  Requêtes sur les tables PERSONNE et PAYS ****/

--R1

SELECT COUNT( DISTINCT cdPays) AS Pays
FROM PERSONNE;

--R2
SELECT COUNT(numpers) AS nbPers, cdPays AS pays, region
FROM PERSONNE
WHERE cdPays IN ('FRA','BEL')
GROUP BY cdPays,region;

--R3

SELECT COUNT(numpers) AS nbPers, cdPays AS pays
FROM PERSONNE
GROUP BY cdPays
HAVING SUM(numpers) > 8;

--R4

SELECT nomPers, pnomPers
FROM PERSONNE
WHERE dateNais = (
  SELECT MIN(dateNais) FROM PERSONNE
);

--R5

SELECT cdPays AS Pays, COUNT(*) AS nbPers /*Séléection de toutes les personnes d'un pays*/
FROM PERSONNE
GROUP BY cdPays /*Regroupement de ces personnes*/
ORDER BY nbPers DESC;

                 
--R6

SELECT cdPays AS Pays, nompers||' '||pnompers AS Personne ,  ROUND(MONTHS_BETWEEN(SYSDATE, dateNais) / 12, 1) AS Âge
FROM PERSONNE
WHERE dateNais = (
  SELECT MIN(dateNais) FROM PERSONNE
);

--R7

SELECT COUNT(p.numpers) AS nbPers, pa.nomfr AS pays
FROM PERSONNE p
RIGHT JOIN PAYS pa ON p.cdPays = pa.cdPays
WHERE lower(pa.continent) = 'océanie' AND UPPER(pa.nomfr) LIKE '%A%E'
GROUP BY pa.nomfr;

            
