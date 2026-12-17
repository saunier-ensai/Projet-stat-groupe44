# Projet-stat-groupe44
Projet statistique 1A -- Groupe 44


# Sujet : Anxiété face aux mathématiques et performances scolaires



## Données

Les données utilisées proviennent de l’enquête PISA 2022 réalisée par l’OCDE.
La base contient 613 744 observations et 1 278 variables.
La principale variable d’intérêt est ANXMAT, un indice mesurant l’anxiété des élèves face aux mathématiques.

La base de données STU_QQQ.rds n'est pas directement disponible sur ce dépôt Git en raison de sa taille importante (647 MB). Elle est donc exclue du suivi Git à l'aide du fichier .gitignore.
La base est conservée séparément sur l'espace de stockage Onyxia Data Lab.



## Packages R


## Avancement du projet

Le suivi des tâches et des livrables est disponible dans
[le suivi du projet](../../issues/1).


## Installation et environnement R

Le projet utilise `renv` afin de garantir que tous les membres
utilisent les mêmes versions des packages R.

### Première utilisation

Après avoir cloné le dépôt, ouvrir le projet dans RStudio
et exécuter :

```r
install.packages("renv")
renv::restore()
```

### Ajout de nouveaux packages

Lors de l'installation d'un nouveau package, actualiser
les dépendances du projet :

```r
renv::snapshot()
```

Penser ensuite à commit et push le fichier `renv.lock`.

### Mise à jour de l'environnement

Après un `git pull`, si le fichier `renv.lock` a été modifié,
exécuter :

```r
renv::restore()
```

## Auteurs

Aenfel GUILLET

Ilona SAUNIER

Hamza HARAKET

Antoine COCHU


## Références

- OCDE, PISA 2022.

- Questionnaire élève PISA 2022.

- Dictionnaire des variables PISA 2022.
