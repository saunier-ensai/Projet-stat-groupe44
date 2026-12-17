# install.packages("dplyr")
# install.packages("ggplot2")
library(dplyr)
library(ggplot2)


##################### Sélection des variables
groupes <- list(
  Anxiete = "ANXMAT",
  Questions_anxiete = paste0("ST292Q0", 1:6, "JA"),
  Profil = c("ST004D01T", "GRADE", "REPEAT"),
  Milieu_social = "ESCS",
  Confiance = c("MATHEFF", "MATHEF21"),
  Motivation = c("MATHMOT", "MATHPERS"),
  Stress = "STRESAGR",
  Environnement_scolaire = c("TEACHSUP", "DISCLIM"),
  Environnement_familial = "FAMSUP",
  Pays = "CNT",
  Mathematiques = paste0("PV", 1:10, "MATH"),
  Lecture = paste0("PV", 1:10, "READ"),
  Sciences = paste0("PV", 1:10, "SCIE")
)

variables <- unique(unlist(groupes, use.names = FALSE))


# verif
setdiff(variables, names(data))


base_etude <- data[, variables]
N <- nrow(base_etude)   # 613 744


##################### Analyse variables individuelles

stat_NA <- data.frame(
  Variable = variables,
  N_valide = sapply(base_etude, function(x) sum(!is.na(x))),
  N_NA = sapply(base_etude, function(x) sum(is.na(x))),
  Pct_NA = round(sapply(base_etude, function(x) mean(is.na(x)) * 100),2),
  row.names = NULL
) %>% arrange(desc(Pct_NA))

View(stat_NA)


#################### Analyse par groupe de variables

stat_groupes <- data.frame(
  Groupe = names(groupes),
  N_variables = lengths(groupes),
  N_complets = sapply(groupes, function(v) sum(complete.cases(base_etude[v]))),
  N_incomplet = N - sapply(groupes, function(v) sum(complete.cases(base_etude[v]))),
  Pct_dispo = round(sapply(groupes, function(v) sum(complete.cases(base_etude[v])))/N*100,2),
  
  row.names = NULL
)
View(stat_groupes)


################### Analyse des variables associées à ANXMAT

N_ANXMAT <- sum(!is.na(base_etude$ANXMAT))

N_complets <- numeric(length(groupes))

for (i in seq_along(groupes)) {
  v <- unique(c("ANXMAT", groupes[[i]]))
  N_complets[i] <- sum(complete.cases(base_etude[v]))
}

stat_groupes_ANXMAT <- data.frame(
  Groupe = paste("ANXMAT +", names(groupes)),
  N_complets = N_complets,
  N_perdus = N_ANXMAT - N_complets,
  Pct_disponible = round(N_complets / N_ANXMAT * 100, 2)
)

View(stat_groupes_ANXMAT)

# tous les élèves ayant répondu à ANXMAT ont aussi répondu aux trois matières ainsi que leur pays
# la plupart des autres groupes conservent 88% et plus
# sauf pour stress qui est a 57% environ
# question sur l'anxiété avec meme pas 4% de donnée = envrion 17 000 lignes sur les 613 000


# il faut étudier parmi les 6 questions la répartition

question <- paste0("ST292Q0", 1:6, "JA")


N_complets_quest <- numeric(length(question))

for (i in seq_along(question)) {
  v <- c("ANXMAT", question[i])
  N_complets_quest[i] <- sum(complete.cases(base_etude[v]))
}

stat_groupes_ANXMAT_question <- data.frame(
  Groupe = paste("ANXMAT +", question),
  N_complets_quest = N_complets_quest,
  N_perdus = N_ANXMAT - N_complets_quest,
  Pct_disponible = round(N_complets_quest / N_ANXMAT * 100, 2)
)

View(stat_groupes_ANXMAT_question)

# OK DECOUVERTE : 3.62%ensemble mais env 83% séparément 
# c'est que : chaque élève (ligne) a une valeur manquante, mais pas sur la même question (variables)
# eleve	    Q1	Q2	Q3	Q4	Q5	Q6
# eleve 1	  NA	-		-		
# eleve 2		-   NA	-			
# eleve 3		-	  -   NA			
# eleve 4		-	  -   - 	NA		
# eleve 5		-		-	  -        NA	
# eleve 6		-		-		-            NA
# Dispo    83	  83  83	83	83	83   %   environ

# TROUVER EXPLIQUATION DANS UNE DOCU DE OCDE : vous pouvez la retrouver dans documentation/docu_sur_variables_ocde.pdf page 394
# les valeurs manquantes observées dans les 6 questions sur l'anxiété s'expliquent par la méthode de construction du questionnaire PISA 2022 : ils utilisent un échantillonage matriciel (within construct matrix sampling)
# ce qui veut dire que les élèves ne recoivent qu'une partie des questions à chaque fois, donc ANXMAT peut être construit sans que les élèves ai repondu aux 6 questions
# CE SONT DONC DES NA STRUCTURELLES !!!!  il faudra donc en tenir compte dans le traitement des NA
