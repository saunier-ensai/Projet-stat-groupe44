# import de la base de données
data <- readRDS("stu_qqq.rds")

# Exploration générale
dim(data)



########################## LIVRABLE 1 : PREMIERE STAT
# Variable d'intêret
x <- data$ANXMAT

# Tableau de stat desc 
summary(x)


############## POUR FAIRE TABLEAU JOLIE PNG
# install.packages("knitr")
library(knitr)

stat_desc <- data.frame(
  `N total` = length(x),
  `N renseigné` = sum(!is.na(x)),
  `NA` = sum(is.na(x)),
  `% NA` = round(mean(is.na(x)) * 100, 2),
  `Min` = round(min(x, na.rm = TRUE), 2),
  `Q1` = round(quantile(x, 0.25, na.rm = TRUE), 2),
  `Médiane` = round(median(x, na.rm = TRUE), 2),
  `Moyenne` = round(mean(x, na.rm = TRUE), 2),
  `Q3` = round(quantile(x, 0.75, na.rm = TRUE), 2),
  `Max` = round(max(x, na.rm = TRUE), 2),
  `Écart-type` = round(sd(x, na.rm = TRUE), 2),
  check.names = FALSE
)


# install.packages("kableExtra")
# install.packages("webshot2")
library(kableExtra)

stat_desc %>%
  kable(
    format = "html",
    caption = "Tableau stat desc de ANXMAT",
    align = "c",
    row.names = FALSE
  ) %>%
  kable_styling(
    bootstrap_options = c("striped", "hover", "condensed", "responsive"),
    full_width = FALSE,
    position = "center",
    font_size = 14
  ) %>%
  row_spec(0, bold = TRUE) %>%
  save_kable("stat_desc.png", zoom = 3)

# On remarque que l’indice ANXMAT présente une moyenne de 0,23 et une médiane de 0,19 des valeurs assez proches. L’écart-type de 1,15 et l’étendue des valeurs (-2.63 | 2.89) montrent tout de même des différences dans les niveaux d’anxiété des élèves. On observe également un taux de valeurs manquantes assez élevé (22,48 %), qu’il faudra prendre en compte dans la suite de notre étude.


# Distribution de ANXMAT
hist(x, col = "steelblue")


# Répartition NA
pie(table(is.na(x)),
    labels = c("Renseignées : 77,52 %", "Manquantes : 22,48 %"),
    col = c("steelblue", "lightgrey"),
    main = "Répartition des valeurs manquantes d'ANXMAT")
