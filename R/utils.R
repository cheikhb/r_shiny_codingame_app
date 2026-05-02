# ============================================================
# Fonctions Utilitaires
# ============================================================

#' Tire n questions aleatoires d'un theme
#' @param questions Liste de toutes les questions
#' @param theme Nom du theme
#' @param n Nombre de questions a tirer
#' @return Liste de n questions
get_random_questions <- function(questions, theme, n = 10) {
  theme_qs <- Filter(function(q) q$theme == theme, questions)
  if (length(theme_qs) <= n) return(theme_qs)
  theme_qs[sample(length(theme_qs), n)]
}

#' Verifie si la reponse de l'utilisateur est correcte
#' @param question Objet question
#' @param user_answer Index de la reponse choisie
#' @return TRUE si correct, FALSE sinon
check_answer <- function(question, user_answer) {
  if (is.null(user_answer) || is.na(user_answer)) return(FALSE)
  as.integer(user_answer) == question$correct
}

#' Formate un bloc de code en HTML
#' @param code Chaine de code
#' @return HTML formate
format_code_block <- function(code) {
  if (is.null(code) || code == "") return("")
  # Remplace les \n par de vrais sauts de ligne
  formatted <- gsub("\\\\n", "\n", code)
  paste0(
    '<pre class="code-block"><code>',
    htmltools::htmlEscape(formatted),
    '</code></pre>'
  )
}

#' Calcule le score final
#' @param answers Vecteur logique de reponses (TRUE/FALSE)
#' @return Liste avec score, total, pourcentage, reussi
calculate_score <- function(answers) {
  score <- sum(answers, na.rm = TRUE)
  total <- length(answers)
  pct <- round(score / total * 100, 1)
  list(
    score = score,
    total = total,
    percentage = pct,
    passed = pct >= 70
  )
}

#' Icone pour chaque theme
#' @param theme Nom du theme
#' @return Icone shiny
get_theme_icon <- function(theme) {
  switch(theme,
    "Python" = icon("python", lib = "font-awesome"),
    "SQL" = icon("database"),
    "Git" = icon("code-branch"),
    "API REST" = icon("plug"),
    icon("question")
  )
}

#' Couleur pour chaque theme
#' @param theme Nom du theme
#' @return Code couleur hex
get_theme_color <- function(theme) {
  switch(theme,
    "Python" = "#3776AB",
    "SQL" = "#E48E00",
    "Git" = "#F05032",
    "API REST" = "#00B894",
    "#6C757D"
  )
}

#' Badge de difficulte
#' @param difficulty Niveau de difficulte
#' @return HTML badge
difficulty_badge <- function(difficulty) {
  color <- switch(difficulty,
    "facile" = "#00b894",
    "moyen" = "#fdcb6e",
    "difficile" = "#e17055",
    "#6c757d"
  )
  label <- switch(difficulty,
    "facile" = "Facile",
    "moyen" = "Moyen",
    "difficile" = "Difficile",
    difficulty
  )
  sprintf('<span class="badge-difficulty" style="background-color: %s;">%s</span>', color, label)
}
