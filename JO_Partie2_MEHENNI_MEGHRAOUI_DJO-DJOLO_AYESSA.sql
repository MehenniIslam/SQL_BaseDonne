/*==============================================================*/
/* Nom de SGBD :  ORACLE Version 11g                            */
/* Date de crï¿½ation :  07/05/2025 14:34:02                      */
/*==============================================================*/


drop table ACHAT cascade constraints;
drop table DEPARTEMENT cascade constraints;
drop table DISCIPLINE cascade constraints;
drop table EPREUVE cascade constraints;
drop table PANIER cascade constraints;
drop table SITE cascade constraints;
drop table TYPESITE cascade constraints;
DROP TABLE ATHLETE CASCADE CONSTRAINTS;
DROP TABLE PARTICIPATION CASCADE CONSTRAINTS;

/*==============================================================*/
/* Table : PANIER                                               */
/*==============================================================*/
create table PANIER 
(
   cdPanier             INTEGER              not null,
   libPanier            VARCHAR2(60)         not null,
   constraint PK_PANIER primary key (cdPanier)
);

/*==============================================================*/
/* Table : DISCIPLINE                                           */
/*==============================================================*/
create table DISCIPLINE 
(
   cdDiscip             CHAR(4)              not null,
   libDiscipFr          VARCHAR2(60)         not null,
   libDiscipAn          VARCHAR2(60),
   constraint PK_DISCIPLINE primary key (cdDiscip)
);

/*==============================================================*/
/* Table : DEPARTEMENT                                          */
/*==============================================================*/
create table DEPARTEMENT 
(
   cdDpt               CHAR(3)              not null,
   nomDpt               VARCHAR2(60)         not null,
   constraint PK_DEPARTEMENT primary key (cdDpt)
);

/*==============================================================*/
/* Table : TYPESITE                                             */
/*==============================================================*/
create table TYPESITE 
(
   numTpSite            INTEGER              not null,
   libTpSite            VARCHAR2(60)         not null,
   constraint PK_TYPESITE primary key (numTpSite)
);

/*==============================================================*/
/* Table : SITE                                                 */
/*==============================================================*/
create table SITE 
(
   cdSite               CHAR(3)              not null,
   numTpSite            INTEGER              not null,
   cdDpt                CHAR(3)              not null,
   nomSite              VARCHAR2(60)         not null,
   arrond               INTEGER             
      constraint CKC_ARROND_SITE check (arrond is null or (arrond between 1 and 20)),
   latitude             NUMBER(11,8)         not null,
   longitude            NUMBER(11,8)         not null,
   constraint PK_SITE primary key (cdSite),
   constraint FK_SITE_SE_SITUER_DEPARTEM foreign key (cdDpt)
         references DEPARTEMENT (cdDpt),
   constraint FK_SITE_APPARTENI_TYPESITE foreign key (numTpSite)
         references TYPESITE (numTpSite)
);

/*==============================================================*/
/* Table : EPREUVE                                              */
/*==============================================================*/
create table EPREUVE 
(
   cdSite               CHAR(3)              not null,
   numEpr               INTEGER              not null,
   cdPanier             INTEGER              not null,
   cdDiscip             CHAR(4)              not null,
   nomEpr               VARCHAR2(50)         not null,
   phase                VARCHAR2(50)         not null,
   genreEpr             CHAR(1)              not null
      constraint CKC_GENREEPR_EPREUVE check (genreEpr in ('M','W','O','X')),
   typeEpr              CHAR(5)              not null
      constraint CKC_TYPEEPR_EPREUVE check (typeEpr in ('ATH','HATH','TEAM','HTEAM','COUP','HCOUP')),
   dateDeb              DATE                 not null,
   dateFin              DATE                 not null,
   tarif                NUMBER(6,2),
   tarifR               NUMBER(6,2),
   constraint PK_EPREUVE primary key (cdSite, numEpr),
   constraint FK_EPREUVE_CORRESPON_PANIER foreign key (cdPanier)
         references PANIER (cdPanier),
   constraint FK_EPREUVE_CONCERNER_DISCIPLI foreign key (cdDiscip)
         references DISCIPLINE (cdDiscip),
   constraint FK_EPREUVE_LI1_SITE foreign key (cdSite)
         references SITE (cdSite)
);

/*==============================================================*/
/* Table : ACHAT                                                */
/*==============================================================*/
create table ACHAT 
(
   numPers              INTEGER              not null,
   cdSite               CHAR(3)              not null,
   numEpr               INTEGER              not null,
   dateAchat            DATE                 not null,
   nbBil                INTEGER              not null,
   nbBilTR              INTEGER,
   modeReglt            CHAR(3)             
      constraint CKC_MODEREGLT_ACHAT check (modeReglt is null or (modeReglt in ('CB','CHQ','ESP'))),
   constraint PK_ACHAT primary key (numPers, cdSite, numEpr, dateAchat),
   constraint FK_ACHAT_LI2_PERSONNE foreign key (numPers)
         references PERSONNE (numPers),
   constraint FK_ACHAT_LI3_EPREUVE foreign key (cdSite, numEpr)
         references EPREUVE (cdSite, numEpr)
);


/* ************************* AJOUTS ******************************* */

/*==============================================================*/
/* Table : ATHLETE                                              */
/*==============================================================*/
CREATE TABLE ATHLETE AS
SELECT 
    numero AS numAth,
    cdPays,
    cdNation AS cdnation,
    nom AS nomAth,
    prenom AS pnomAth,
    DECODE(genre, 'Female', 'F', 'Male', 'M') AS genreAth,
    birth_date AS dateNais
FROM JO2024.ATHLETE_IMPORT
WHERE cdNation IS NOT NULL AND cdPays IS NOT NULL;

ALTER TABLE ATHLETE ADD ( 
                         CONSTRAINT pk_Athletee PRIMARY KEY (numAth),
                         CONSTRAINT fk_cdNationn FOREIGN KEY (cdnation)
                                    REFERENCES PAYS (cdpays)
                                    ON DELETE SET NULL,
                         CONSTRAINT fk_cdpayss FOREIGN KEY (cdPays)
                                    REFERENCES PAYS (cdPays)
                                    ON DELETE SET NULL);

/*==============================================================*/
/* Table : PARTICIPATION                                        */
/*==============================================================*/
create table PARTICIPATION 
(
   numAth               INTEGER              not null,
   cdSite               CHAR(3)              not null,
   numEpr               INTEGER              not null,
   constraint PK_PARTICIPATION primary key (cdSite, numAth, numEpr),
   constraint FK_PARTICIP_PARTICIPE_ATHLETE foreign key (numAth)
         references ATHLETE (numAth) ,
   constraint FK_PARTICIP_PARTICIPE_EPREUVE foreign key (cdSite, numEpr)
         references EPREUVE (cdSite, numEpr) 
);

/*****PARTIE 2****/

/**CHARGEMENT DE LA BASE JO_2024**/

/**Insertion pour la table TYPESITE**/
INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('1','Centre aquatique');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('2','Espace urbain emblï¿½matique');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('3','Salle intï¿½rieure');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('4','Site naturel/plein air');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('5','Stade');

INSERT INTO TYPESITE(numtpsite,libtpsite)
VALUES              ('6','Vï¿½lodrome');

/**Insertion pour la table PANIER**/

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('1','Prï¿½liminaires/Sï¿½ries');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('2','Qualifications');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('3','Demi-finales');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('4','Finales');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('5','Eliminatoires');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('6','Repï¿½chage');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('7','Match pour le bronze');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('8','Entraï¿½nements');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('9','Match de classement');

INSERT INTO PANIER (cdpanier,libpanier)
VALUES             ('10','Inclassables');


/**Insertion pour la table DEPARTEMENT**/

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('06','Alpes-Maritimes');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('13','Bouches-du-Rhï¿½ne');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('33','Gironde');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('36','Indre');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('42','Loire');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('44','Loire-Atlantique');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('59','Nord');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('69','Rhï¿½ne');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('75','Paris');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('77','Seine-et-Marne');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('78','Yvellines');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('92','Hauts-de-Seine');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('93','Seine-Saint-Denis');

INSERT INTO DEPARTEMENT (cddpt,nomdpt)
VALUES                  ('987','Nouvelle-Calï¿½donie');

COMMIT;

/**Insertion pour la table DISCIPLINE**/
INSERT INTO DISCIPLINE
SELECT *
FROM JO2024.DISCIPLINE_IMPORT;

/**Insertion pour la table ATHLETE**/
ALTER TABLE ATHLETE ADD ( 
cdDiscip CHAR(4)
);

ALTER TABLE ATHLETE 
ADD CONSTRAINT fk_cdDiscip FOREIGN KEY (cdDiscip)
REFERENCES DISCIPLINE (cdDiscip);


UPDATE ATHLETE a
SET cdDiscip = (
    SELECT ai.DISCIPLINE
    FROM JO2024.ATHLETE_IMPORT ai
    WHERE ai.numero = a.numAth
      AND ai.DISCIPLINE IS NOT NULL
)
WHERE EXISTS (
    SELECT 1
    FROM JO2024.ATHLETE_IMPORT ai
    WHERE ai.numero = a.numAth
      AND ai.DISCIPLINE IS NOT NULL
);


INSERT INTO SITE (cdSite, numTpSite, cdDpt, nomSite, latitude, longitude)
SELECT DISTINCT 
    e.cdSite, 
    1,
    '06', 
    'NomParDefaut',
    0, 0
FROM JO2024.EPREUVE_IMPORT e
WHERE e.cdSite NOT IN (SELECT cdSite FROM SITE);

INSERT INTO EPREUVE (cdSite, numEpr, cdPanier, cdDiscip, nomEpr, phase, genreEpr, typeEpr, dateDeb, dateFin, tarif, tarifR)
SELECT 
    e.cdSite, 
    e.numEpr, 
    e.cdPanier, 
    e.cdDiscip, 
    e.nomEpr, 
    e.phase, 
    e.genreEpr, 
    e.typeEpr, 
    e.dateDeb, 
    e.dateFin, 
    e.tarif, 
    e.tarifR
FROM JO2024.EPREUVE_IMPORT e
WHERE NOT EXISTS (
    SELECT 1 FROM EPREUVE ep WHERE ep.cdSite = e.cdSite AND ep.numEpr = e.numEpr
);

INSERT INTO ATHLETE (numAth, cdPays, cdNation, nomAth, pnomAth, genreAth, dateNais, cdDiscip)
SELECT ai.numero, ai.cdpays, ai.cdnation, ai.nom, ai.prenom, SUBSTR(ai.genre, 1, 1), ai.birth_date, ai.discipline
FROM JO2024.ATHLETE_IMPORT ai
WHERE ai.numero IN (
    SELECT DISTINCT pi.numAth
    FROM JO2024.PARTICIPATION_IMPORT pi
    WHERE NOT EXISTS (
        SELECT 1 FROM ATHLETE a WHERE a.numAth = pi.numAth
    )
)
AND NOT EXISTS (
    SELECT 1 FROM ATHLETE a WHERE a.numAth = ai.numero
);


INSERT INTO PARTICIPATION (numAth, cdSite, numEpr)
SELECT DISTINCT pi.numAth, pi.cdSite, pi.numEpr
FROM JO2024.PARTICIPATION_IMPORT pi
WHERE NOT EXISTS (
    SELECT 1 FROM PARTICIPATION p
    WHERE p.numAth = pi.numAth
      AND p.cdSite = pi.cdSite
      AND p.numEpr = pi.numEpr
)
AND EXISTS (
    SELECT 1 FROM ATHLETE a
    WHERE a.numAth = pi.numAth
);



CREATE TABLE ACCUEIL (
    cdDiscip CHAR(4) NOT NULL,
    cdSite CHAR(3) NOT NULL
);


DELETE FROM ACCUEIL a
WHERE NOT EXISTS (SELECT 1 FROM DISCIPLINE d WHERE d.cdDiscip = a.cdDiscip)
   OR NOT EXISTS (SELECT 1 FROM SITE s WHERE s.cdSite = a.cdSite);

-- erreur normal car table nom supprimer donc pk deja existante
ALTER TABLE ACCUEIL
ADD CONSTRAINT PK_ACCUEIL PRIMARY KEY (cdDiscip, cdSite);

ALTER TABLE ACCUEIL
ADD CONSTRAINT FK_ACCUEIL_DISCIPLINE FOREIGN KEY (cdDiscip)
REFERENCES DISCIPLINE (cdDiscip);

ALTER TABLE ACCUEIL
ADD CONSTRAINT FK_ACCUEIL_SITE FOREIGN KEY (cdSite)
REFERENCES SITE (cdSite);

-- personne deja inserer ne pas supprimer 
--INSERT INTO PERSONNE (numPers, nomPers, pnomPers, dateNais, cdPays)
--VALUES (1002, 'Mehenni', 'Islam', TO_DATE('2006-08-23', 'YYYY-MM-DD'), 'ESP');
--INSERT INTO PERSONNE (numPers, nomPers, pnomPers, dateNais, cdPays)
--VALUES (1001, 'Lipton', 'Peche', TO_DATE('1990-05-01', 'YYYY-MM-DD'), 'FRA');

--INSERT INTO PERSONNE (numPers, nomPers, pnomPers, dateNais, cdPays)
--VALUES (1003, 'Dojo-Djolo', 'Yannyck', TO_DATE('1995-11-20', 'YYYY-MM-DD'), 'COG');

--INSERT INTO PERSONNE (numPers, nomPers, pnomPers, dateNais, cdPays)
--VALUES (1004, 'Durden', 'Alice', TO_DATE('1994-03-03', 'YYYY-MM-DD'), 'FRA');

--INSERT INTO PERSONNE (numPers, nomPers, pnomPers, dateNais, cdPays)
--VALUES (1005, 'Martin', 'Claire', TO_DATE('1993-08-12', 'YYYY-MM-DD'), 'FRA');


INSERT INTO ACHAT (NUMPERS, CDSITE, NUMEPR, DATEACHAT, NBBIL, NBBILTR, MODEREGLT)
SELECT 1001, e.cdSite, e.numEpr, SYSDATE - (ROWNUM * 7), 1, 0, 'CB'
FROM EPREUVE e
WHERE e.cdSite = 'TRO';

INSERT INTO ACHAT (NUMPERS, CDSITE, NUMEPR, DATEACHAT, NBBIL, NBBILTR, MODEREGLT)
SELECT 1001, e.cdSite, e.numEpr, SYSDATE - 30, 1, 0, 'CB'
FROM EPREUVE e
WHERE e.cdSite = 'CDM' AND ROWNUM = 1;


INSERT INTO ACHAT (NUMPERS, CDSITE, NUMEPR, DATEACHAT, NBBIL, NBBILTR, MODEREGLT)
SELECT 1002, e.cdSite, e.numEpr, SYSDATE - 100, 1, 0, 'CB'
FROM EPREUVE e
WHERE e.cdSite = 'AQC';


INSERT INTO ACHAT (NUMPERS, CDSITE, NUMEPR, DATEACHAT, NBBIL, NBBILTR, MODEREGLT)
SELECT 1003, e.cdSite, e.numEpr, SYSDATE - 200, 1, 0, 'CB'
FROM EPREUVE e
WHERE e.cdSite = 'MRS';


/**EXTRACTION DE LA BASE**/

/**R1, 3 lignes affichées**/
SELECT DISTINCT pnompers||' '||nompers AS pers, UPPER(nomfr)AS pays
FROM PERSONNE p JOIN PAYS py ON p.cdpays = py.cdpays 
JOIN ACHAT ach ON p.numpers = ach.numpers JOIN EPREUVE ep ON ach.numepr = ep.numepr
JOIN SITE st ON ep.cdsite = st.cdsite
WHERE cddpt  NOT LIKE '%75%';

/**R2, 0 lignes affichées**/
SELECT NOMEPR, LIBPANIER, NOMSITE, ach.NBBIL, 
    ach.NBBILTR, 
    ep.TARIF,
    ep.TARIFR,
    (NBBIL * ep.tarif) AS recette, TYPEEPR
FROM EPREUVE ep JOIN PANIER pa ON ep.cdpanier = pa.cdpanier 
JOIN ACHAT ach ON ep.numepr = ach.numepr
JOIN SITE st ON ep.cdsite = st.cdsite
WHERE pa.LIBPANIER LIKE '%final%' AND ep.TYPEEPR IN ('ATH','HATH') 
AND st.NOMSITE LIKE '%ARENA%'
ORDER BY pa.LIBPANIER;

/**R3, 50 lignes**/
SELECT libtpsite, nomsite, dp.libdiscipfr
FROM TYPESITE tp JOIN SITE st ON tp.numtpsite = st.numtpsite
LEFT JOIN EPREUVE ep ON ep.cdSite = st.cdSite LEFT JOIN ASSOCIER ass ON ep.numepr = ass.numepr
LEFT JOIN discipline dp ON ass.cddiscip = dp.cddiscip
WHERE tp.libtpsite LIKE 'Espace urbain%'
ORDER BY st.nomsite, dp.libdiscipfr;

/**R4,Version 1, 138 lignes**/
SELECT ath.nomath || ' ' || ath.pnomath AS NomAthlete, 
       ep.cddiscip AS Discipline, 
       ath.cdpays AS PaysRepr, 
       ath.cdnation AS Nationalite
FROM ATHLETE ath 
JOIN PARTICIPATION pa ON ath.numath = pa.numath 
JOIN EPREUVE ep ON pa.numepr = ep.numepr 
WHERE ath.CDPAYS != ath.CDNATION;

--V2
SELECT a.nomath || ' ' || a.pnomath , e.cddiscip AS Discipline
FROM EPREUVE e
JOIN PARTICIPATION p ON e.numepr = p.numepr
JOIN ATHLETE a ON p.numath = a.numath
WHERE a.numath IN (
    SELECT numath FROM ATHLETE WHERE CDPAYS != CDNATION
);

--v3

/**R5,**/
SELECT UPPER(nomath)||' '||ath.pnomath AS ATHLETE, 
nomPers||' '||pnomPers AS SPECTATEUR, EXTRACT(YEAR FROM pe.dateNais) AS "Année de naissance"
FROM ATHLETE ath
JOIN PAYS pa ON ath.cdPays = pa.cdPays
JOIN PERSONNE pe ON pa.cdPays = pe.cdpays
WHERE ath.CDPAYS LIKE '%FRA%'AND pe.CDPAYS LIKE 'FRA'
AND ath.dateNais < TO_DATE('1985-10-05', 'YYYY-MM-DD')
AND pe.datenais < TO_DATE('1985-10-05', 'YYYY-MM-DD');



/******B*****/
--nombre de sites situés dans le département dont le code est 06
SELECT COUNT(*) AS "Nombre de sites"
FROM SITE
WHERE cdDpt = (SELECT cdDpt FROM DEPARTEMENT WHERE cdDpt = '06');

--retourne les disciplines où le tarif des épreuves est au-dessus de la moyenne et affiche le nombre d’épreuves correspondantes
SELECT ep.cddiscip, COUNT(*) AS nbEpreuves
FROM EPREUVE ep
WHERE ep.cddiscip IS NOT NULL
AND ep.tarif > (SELECT AVG(tarif) FROM EPREUVE WHERE tarif IS NOT NULL)
GROUP BY ep.cddiscip;

/**calcule la recette totale des billets vendus pour chaque discipline et site
(même les épreuves sans achats) dont le tarif est entre 20 et 50**/
SELECT ep.cddiscip, st.nomSite, SUM(ac.nbBil * ep.tarif) AS recetteTotale
FROM EPREUVE ep
LEFT JOIN SITE st ON ep.cdSite = st.cdSite
LEFT JOIN ACHAT ac ON ep.numEpr = ac.numEpr
WHERE ep.tarif BETWEEN 20 AND 50
GROUP BY ep.cddiscip, st.nomSite;

/** liste des pays, des sites, et du total de billets vendus
en groupant par ceux ayant plus de 3 billets vendus**/
SELECT p.nomFr AS nomPays, st.nomSite, SUM(ac.nbBil) AS totalBilletsVendus
FROM PAYS p
JOIN PERSONNE pe ON p.cdPays = pe.cdPays
JOIN ACHAT ac ON pe.numPers = ac.numPers
JOIN SITE st ON ac.cdSite = st.cdSite
GROUP BY p.nomFr, st.nomSite
HAVING SUM(ac.nbBil) > 3;

/**Division, athlètes qui ont participé à toutes 
les épreuves du département 36 en août 2024
**/
SELECT ath.numAth, UPPER(ath.nomAth) || ' ' || UPPER(ath.pnomAth) AS "Nom-Prénom"
FROM ATHLETE ath
WHERE NOT EXISTS (
    SELECT ep.numEpr FROM EPREUVE ep
    WHERE ep.cdSite IN (SELECT cdSite FROM SITE WHERE cdDpt = '36')
    AND ep.dateDeb BETWEEN TO_DATE('2024-08-01', 'YYYY-MM-DD')
    AND TO_DATE('2024-08-31', 'YYYY-MM-DD')
    AND ep.numEpr NOT IN (
        SELECT pa.numEpr FROM PARTICIPATION pa WHERE pa.numAth = ath.numAth
    )
);
/**PRIVILEGES**/
grant UPDATE (nbBil, nbBilTR, dateAchat, modeReglt)
on "MEHE0005"."ACHAT" to "DJO-0001" with grant option;

CREATE VIEW EPREUVE_AOUT_2024_DPT_36_LIMITEE AS
SELECT cdSite, numEpr, nomEpr, dateDeb, dateFin, phase
FROM EPREUVE
WHERE dateDeb BETWEEN TO_DATE('2024-08-01', 'YYYY-MM-DD')
AND TO_DATE('2024-08-31', 'YYYY-MM-DD')
AND cdSite IN (SELECT cdSite FROM SITE WHERE cdDpt = '36');


GRANT INSERT, UPDATE (cdSite, numEpr, nomEpr, dateDeb, dateFin,phase)
ON "MEHE0005"."EPREUVE_AOUT_2024_DPT_36_LIMITEE"
TO "DJO-0001" with grant option;

/**Requêtes du binôme**/
--Sur EPREUVE
/*UPDATE MEHE0005.EPREUVE_AOUT_2024_DPT_36_LIMITEE
SET dateDeb = dateDeb + 30,
    dateFin = dateFin + 30
WHERE nomEpr = 'SKEET MEN'
AND phase LIKE '%FINAL%';*/

--Sur ACHAT
/*DELETE FROM ACHAT
WHERE dateAchat > (SELECT dateFin FROM EPREUVE 
                   WHERE ACHAT.numEpr = EPREUVE.numEpr);*/








