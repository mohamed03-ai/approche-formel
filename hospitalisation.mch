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

END
