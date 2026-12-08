/* Gestion d'hospitalisation de patients dans un service medical */
MACHINE
    hospitalisation

SETS
    PATIENTS ;
    SOINS ;
    RESULTAT = {hospitalise, attente}

CONSTANTS
    maxLit

PROPERTIES
    /* nombre maximum de lits, numerotes de 1 a maxLit */
    maxLit : NAT1

VARIABLES
    PAT_HOS,
    occupation

INVARIANT
    /* patients en hospitalisation */
    PAT_HOS <: PATIENTS &
    /* un patient occupe un et un seul lit, un lit au plus un patient */
    occupation : PAT_HOS >-> 1..maxLit

INITIALISATION
    PAT_HOS := {} ||
    occupation := {}

END
