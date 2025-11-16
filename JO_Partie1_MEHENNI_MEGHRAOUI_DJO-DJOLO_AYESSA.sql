/*==============================================================*/
/* Nom de SGBD :  ORACLE Version 11g                            */
/* Date de cr�ation :  17/05/2025 16:15:05                      */
/*==============================================================*/


drop table ACHAT cascade constraints;

drop table ASSOCIER cascade constraints;

drop table DEPARTEMENT cascade constraints;

drop table DISCIPLINE cascade constraints;

drop table EPREUVE cascade constraints;

drop table PANIER cascade constraints;

drop table SITE cascade constraints;

drop table TYPESITE cascade constraints;

/*==============================================================*/
/* Table : PANIER                                               */
/*==============================================================*/
create table PANIER 
(
   cdpanier             INTEGER              not null,
   libPanier            VARCHAR2(60)         not null,
   constraint PK_PANIER primary key (cdpanier)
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
/* Table : DEPARTEMENT                                          */
/*==============================================================*/
create table DEPARTEMENT 
(
   cdDpt                CHAR(3)              not null,
   nomDpt               VARCHAR2(60)         not null,
   constraint PK_DEPARTEMENT primary key (cdDpt)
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
   longitude            NUMBER(11,8),
   latitude             NUMBER(11,8),
   constraint PK_SITE primary key (cdSite),
   constraint FK_SITE_CARACTERI_TYPESITE foreign key (numTpSite)
         references TYPESITE (numTpSite),
   constraint FK_SITE_LOCALISER_DEPARTEM foreign key (cdDpt)
         references DEPARTEMENT (cdDpt)
);

/*==============================================================*/
/* Table : EPREUVE                                              */
/*==============================================================*/
create table EPREUVE 
(
   cdSite               CHAR(3)              not null,
   numEpr               INTEGER              not null,
   cdpanier             INTEGER              not null,
   nomEpr               VARCHAR2(60)         not null,
   phase                VARCHAR2(60)         not null,
   genreEpr             CHAR(1)              not null
      constraint CKC_GENREEPR_EPREUVE check (genreEpr in ('M','W','O','X')),
   typeEpr              CHAR(5)              not null
      constraint CKC_TYPEEPR_EPREUVE check (typeEpr in ('ATH','HATH','TEAM','HTEAM','COUP','HCOUP')),
   dateDeb              DATE,
   dateFin              DATE,
   tarif                NUMBER(6,2),
   tarifR               NUMBER(6,2),
   constraint PK_EPREUVE primary key (cdSite, numEpr),
   constraint FK_EPREUVE_REGROUPER_PANIER foreign key (cdpanier)
         references PANIER (cdpanier),
   constraint FK_EPREUVE_ORGANISER_SITE foreign key (cdSite)
         references SITE (cdSite),
   constraint check_dateFin CHECK (dateFin >= dateDeb)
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
   nbBil                INTEGER,
   nbBilTR              INTEGER,
   modeRglt             CHAR(3)              not null
      constraint CKC_MODERGLT_ACHAT check (modeRglt in ('CB','CHQ','ESP')),
   constraint PK_ACHAT primary key (numPers, cdSite, numEpr, dateAchat),
   constraint FK_ACHAT_EFFECTUER_PERSONNE foreign key (numPers)
         references PERSONNE (numPers),
   constraint FK_ACHAT_CONCERNER_EPREUVE foreign key (cdSite, numEpr)
         references EPREUVE (cdSite, numEpr)
);

/*==============================================================*/
/* Table : DISCIPLINE                                           */
/*==============================================================*/
create table DISCIPLINE 
(
   cdDiscip             CHAR(4)              not null,
   libDiscipFr          VARCHAR2(60)         not null,
   libDiscipAn          VARCHAR2(60)         not null,
   constraint PK_DISCIPLINE primary key (cdDiscip)
);

/*==============================================================*/
/* Table : ASSOCIER                                             */
/*==============================================================*/
create table ASSOCIER 
(
   cdSite               CHAR(3)              not null,
   numEpr               INTEGER              not null,
   cdDiscip             CHAR(4)              not null,
   constraint PK_ASSOCIER primary key (cdSite, numEpr, cdDiscip),
   constraint FK_ASSOCIER_ASSOCIER_EPREUVE foreign key (cdSite, numEpr)
         references EPREUVE (cdSite, numEpr),
   constraint FK_ASSOCIER_ASSOCIER2_DISCIPLI foreign key (cdDiscip)
         references DISCIPLINE (cdDiscip)
);

