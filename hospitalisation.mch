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
    occupation,
    PAT_ATT,
    soins,
    archive,
    patients_archives

INVARIANT
    /* patients en hospitalisation */
    PAT_HOS <: PATIENTS &
    /* un patient occupe un et un seul lit, un lit au plus un patient */
    occupation : PAT_HOS >-> 1..maxLit &
    /* file d'attente FIFO, sans doublon */
    PAT_ATT : iseq(PATIENTS) &
    /* un patient est soit hospitalise, soit en attente */
    ran(PAT_ATT) /\ PAT_HOS = {} &
    /* personne n'attend tant qu'un lit est libre */
    (PAT_ATT /= [] => ran(occupation) = 1..maxLit) &
    /* des soins uniquement pour les patients hospitalises */
    soins : PAT_HOS <-> SOINS &
    /* archive : patients sortis et soins qu'ils ont eus */
    patients_archives <: PATIENTS &
    archive : PATIENTS <-> SOINS &
    dom(archive) <: patients_archives

INITIALISATION
    PAT_HOS := {} ||
    occupation := {} ||
    PAT_ATT := [] ||
    soins := {} ||
    archive := {} ||
    patients_archives := {}

OPERATIONS

    /* affecte le soin ss au patient hospitalise pp */
    prescrire(ss, pp) =
    PRE
        ss : SOINS &
        pp : PAT_HOS
    THEN
        soins := soins \/ {pp |-> ss}
    END
    ;

    /* hospitalise pp s'il reste un lit, sinon le met en attente (lt = 0) */
    lt, res <-- hospitaliser(pp) =
    PRE
        pp : PATIENTS &
        pp /: PAT_HOS &
        pp /: ran(PAT_ATT)
    THEN
        IF ran(occupation) /= 1..maxLit
        THEN
            ANY lit, soins_init
            WHERE
                lit : 1..maxLit - ran(occupation) &
                soins_init <: SOINS
            THEN
                PAT_HOS := PAT_HOS \/ {pp} ||
                occupation := occupation \/ {pp |-> lit} ||
                soins := soins \/ ({pp} * soins_init) ||
                lt := lit ||
                res := hospitalise
            END
        ELSE
            PAT_ATT := PAT_ATT <- pp ||
            lt := 0 ||
            res := attente
        END
    END

END
