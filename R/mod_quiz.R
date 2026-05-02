# ============================================================
# Module Quiz - Coeur de l'application
# ============================================================

mod_quiz_ui <- function(id) {
  ns <- NS(id)
  tagList(
    div(class = "quiz-container",
      uiOutput(ns("quiz_placeholder")),
      uiOutput(ns("quiz_content"))
    )
  )
}

mod_quiz_server <- function(id, app_state, all_questions) {
  moduleServer(id, function(input, output, session) {
    ns <- session$ns

    # State interne du quiz
    quiz <- reactiveValues(
      questions = list(),
      current = 1,
      answers = c(),
      answered = FALSE,
      show_solution = FALSE,
      finished = FALSE
    )

    # Initialisation quand le theme change
    observeEvent(app_state$selected_theme, {
      req(app_state$selected_theme)
      quiz$questions <- get_random_questions(all_questions, app_state$selected_theme, 10)
      quiz$current <- 1
      quiz$answers <- rep(NA, length(quiz$questions))
      quiz$answered <- FALSE
      quiz$show_solution <- FALSE
      quiz$finished <- FALSE
    })

    # Placeholder when no theme selected
    output$quiz_placeholder <- renderUI({
      if (length(quiz$questions) > 0) return(NULL)
      div(class = "empty-state", style = "text-align:center; padding:80px 20px;",
        icon("question-circle", class = "empty-icon", style = "font-size:4rem; color:#8892b0; margin-bottom:20px;"),
        h2("Aucun theme selectionne", style = "color:#e6e6fa;"),
        p("Retournez a l'accueil pour choisir un theme et commencer un quiz.", style = "color:#8892b0; font-size:1.1rem;"),
        actionButton(session$ns("go_home_from_quiz"), "Retour a l'accueil",
          class = "btn-start btn-python", icon = icon("home"),
          style = "margin-top: 20px;")
      )
    })

    # Navigation from quiz placeholder
    observeEvent(input$go_home_from_quiz, {
      app_state$current_page <- "home"
      app_state$selected_theme <- NULL
    })

    # Rendu principal
    output$quiz_content <- renderUI({
      req(length(quiz$questions) > 0)

      if (quiz$finished) {
        return(render_results_screen())
      }

      q <- quiz$questions[[quiz$current]]
      total <- length(quiz$questions)
      progress_pct <- ((quiz$current - 1) / total) * 100
      theme_color <- get_theme_color(app_state$selected_theme)

      tagList(
        # Header du quiz
        div(class = "quiz-header",
          div(class = "quiz-theme-badge", style = paste0("background:", theme_color),
            get_theme_icon(app_state$selected_theme),
            span(app_state$selected_theme)
          ),
          div(class = "quiz-progress-info",
            span(class = "quiz-counter",
              paste("Question", quiz$current, "/", total)
            ),
            span(class = "quiz-score-live",
              icon("star"),
              paste(sum(quiz$answers == TRUE, na.rm = TRUE), "pts")
            )
          )
        ),

        # Barre de progression
        div(class = "progress-bar-container",
          div(class = "progress-bar-fill",
            style = paste0("width:", progress_pct, "%; background:", theme_color)
          )
        ),

        # Question
        div(class = "question-card",
          div(class = "question-header",
            h3(class = "question-text", q$question),
            HTML(difficulty_badge(q$difficulty))
          ),

          # Bloc de code si present
          if (!is.null(q$code) && q$code != "") {
            HTML(format_code_block(q$code))
          },

          # Choix
          div(class = "choices-container",
            radioButtons(
              ns("user_choice"),
              label = NULL,
              choices = setNames(seq_along(q$choices), q$choices),
              selected = character(0)
            )
          ),

          # Boutons
          div(class = "quiz-actions",
            if (!quiz$answered) {
              actionButton(ns("validate"), "Valider",
                class = "btn-validate", icon = icon("check"))
            } else {
              tagList(
                # Feedback
                if (quiz$answers[quiz$current]) {
                  div(class = "feedback correct",
                    icon("check-circle"),
                    span("Bonne reponse !")
                  )
                } else {
                  div(class = "feedback incorrect",
                    icon("times-circle"),
                    span("Mauvaise reponse"),
                    span(class = "correct-answer",
                      paste("Reponse correcte :", q$choices[q$correct])
                    )
                  )
                },

                # Solution
                if (!quiz$show_solution) {
                  actionButton(ns("show_solution"), "Voir l'explication",
                    class = "btn-solution", icon = icon("lightbulb"))
                } else {
                  div(class = "solution-box",
                    icon("lightbulb"),
                    p(q$explanation)
                  )
                },

                # Suivant
                if (quiz$current < total) {
                  actionButton(ns("next_q"), "Question suivante",
                    class = "btn-next", icon = icon("arrow-right"))
                } else {
                  actionButton(ns("finish"), "Terminer le test",
                    class = "btn-finish", icon = icon("flag-checkered"))
                }
              )
            }
          )
        )
      )
    })

    # Valider la reponse
    observeEvent(input$validate, {
      req(input$user_choice)
      q <- quiz$questions[[quiz$current]]
      is_correct <- check_answer(q, input$user_choice)
      quiz$answers[quiz$current] <- is_correct
      quiz$answered <- TRUE
    })

    # Voir la solution
    observeEvent(input$show_solution, {
      quiz$show_solution <- TRUE
    })

    # Question suivante
    observeEvent(input$next_q, {
      quiz$current <- quiz$current + 1
      quiz$answered <- FALSE
      quiz$show_solution <- FALSE
      updateRadioButtons(session, "user_choice", selected = character(0))
    })

    # Terminer
    observeEvent(input$finish, {
      result <- calculate_score(quiz$answers)
      new_row <- data.frame(
        theme = app_state$selected_theme,
        date = format(Sys.time(), "%d/%m/%Y %H:%M"),
        score = paste0(result$score, "/", result$total),
        percentage = result$percentage,
        status = ifelse(result$passed, "Reussi", "Echoue"),
        stringsAsFactors = FALSE
      )
      app_state$history <- rbind(app_state$history, new_row)
      quiz$finished <- TRUE
    })

    # Ecran de resultats
    render_results_screen <- function() {
      result <- calculate_score(quiz$answers)
      theme_color <- get_theme_color(app_state$selected_theme)

      tagList(
        div(class = "results-screen",
          div(class = "results-header",
            if (result$passed) {
              tagList(
                div(class = "result-icon success", icon("trophy")),
                h2("Felicitations !"),
                p("Vous avez reussi le test !")
              )
            } else {
              tagList(
                div(class = "result-icon failure", icon("redo")),
                h2("Dommage..."),
                p("Vous n'avez pas atteint le seuil de 70%")
              )
            }
          ),

          # Score circulaire
          div(class = "score-display",
            div(class = paste0("score-circle ", ifelse(result$passed, "passed", "failed")),
              style = paste0("border-color:", ifelse(result$passed, "#00b894", "#e17055")),
              span(class = "score-number", paste0(result$percentage, "%")),
              span(class = "score-label", paste0(result$score, "/", result$total))
            )
          ),

          # Details
          div(class = "results-details",
            h3("Detail des reponses"),
            div(class = "answers-list",
              lapply(seq_along(quiz$questions), function(i) {
                q <- quiz$questions[[i]]
                is_correct <- quiz$answers[i]
                div(class = paste0("answer-item ", ifelse(is_correct, "correct", "incorrect")),
                  span(class = "answer-num", paste0("Q", i)),
                  span(class = "answer-text",
                    substr(q$question, 1, 60),
                    if (nchar(q$question) > 60) "..."
                  ),
                  span(class = "answer-icon",
                    if (is_correct) icon("check") else icon("times")
                  )
                )
              })
            )
          ),

          # Actions
          div(class = "results-actions",
            actionButton(ns("retry"), "Recommencer ce theme",
              class = "btn-retry", icon = icon("redo")),
            actionButton(ns("go_home"), "Choisir un autre theme",
              class = "btn-home", icon = icon("home"))
          )
        )
      )
    }

    # Recommencer
    observeEvent(input$retry, {
      quiz$questions <- get_random_questions(all_questions, app_state$selected_theme, 10)
      quiz$current <- 1
      quiz$answers <- rep(NA, length(quiz$questions))
      quiz$answered <- FALSE
      quiz$show_solution <- FALSE
      quiz$finished <- FALSE
    })

    # Retour accueil
    observeEvent(input$go_home, {
      app_state$selected_theme <- NULL
      app_state$current_page <- "home"
    })
  })
}
