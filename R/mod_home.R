# ============================================================
# Module Home - Page d'accueil
# ============================================================

mod_home_ui <- function(id) {
  ns <- NS(id)
  tagList(
    # Hero section
    div(class = "hero-section",
      div(class = "hero-content",
        h1(class = "hero-title",
          span(class = "hero-icon", icon("code")),
          "CodinGame Quiz"
        ),
        p(class = "hero-subtitle",
          "Testez vos competences techniques avec des quiz inspires de CodinGame"
        ),
        p(class = "hero-description",
          "Choisissez un theme ci-dessous et repondez a 10 questions pour evaluer votre niveau."
        )
      )
    ),

    # Stats session
    div(class = "stats-bar",
      div(class = "stat-item",
        span(class = "stat-number", textOutput(ns("total_tests"), inline = TRUE)),
        span(class = "stat-label", "Tests completes")
      ),
      div(class = "stat-item",
        span(class = "stat-number", textOutput(ns("avg_score"), inline = TRUE)),
        span(class = "stat-label", "Score moyen")
      ),
      div(class = "stat-item",
        span(class = "stat-number", textOutput(ns("best_theme"), inline = TRUE)),
        span(class = "stat-label", "Meilleur theme")
      )
    ),

    # Theme cards
    h2(class = "section-title", icon("layer-group"), " Choisissez votre theme"),
    div(class = "theme-grid",
      # Python Card
      div(class = "theme-card theme-python",
        div(class = "card-header-custom",
          icon("python", lib = "font-awesome", class = "card-icon"),
          h3("Python")
        ),
        p(class = "card-desc", "Variables, fonctions, classes, decorateurs, comprehensions, modules..."),
        div(class = "card-meta",
          span(class = "badge-count", icon("question-circle"), " 20 questions"),
          span(class = "badge-time", icon("clock"), " ~10 min")
        ),
        actionButton(ns("start_python"), "Commencer le test",
          class = "btn-start btn-python", icon = icon("play"))
      ),

      # SQL Card
      div(class = "theme-card theme-sql",
        div(class = "card-header-custom",
          icon("database", class = "card-icon"),
          h3("SQL")
        ),
        p(class = "card-desc", "SELECT, JOIN, GROUP BY, sous-requetes, indexation, transactions..."),
        div(class = "card-meta",
          span(class = "badge-count", icon("question-circle"), " 20 questions"),
          span(class = "badge-time", icon("clock"), " ~10 min")
        ),
        actionButton(ns("start_sql"), "Commencer le test",
          class = "btn-start btn-sql", icon = icon("play"))
      ),

      # Git Card
      div(class = "theme-card theme-git",
        div(class = "card-header-custom",
          icon("code-branch", class = "card-icon"),
          h3("Git")
        ),
        p(class = "card-desc", "Commits, branches, merge, rebase, stash, cherry-pick, workflows..."),
        div(class = "card-meta",
          span(class = "badge-count", icon("question-circle"), " 20 questions"),
          span(class = "badge-time", icon("clock"), " ~10 min")
        ),
        actionButton(ns("start_git"), "Commencer le test",
          class = "btn-start btn-git", icon = icon("play"))
      ),

      # API REST Card
      div(class = "theme-card theme-api",
        div(class = "card-header-custom",
          icon("plug", class = "card-icon"),
          h3("API REST")
        ),
        p(class = "card-desc", "HTTP, verbes, codes status, JWT, CORS, pagination, HATEOAS..."),
        div(class = "card-meta",
          span(class = "badge-count", icon("question-circle"), " 20 questions"),
          span(class = "badge-time", icon("clock"), " ~10 min")
        ),
        actionButton(ns("start_api"), "Commencer le test",
          class = "btn-start btn-api", icon = icon("play"))
      )
    )
  )
}

mod_home_server <- function(id, app_state) {
  moduleServer(id, function(input, output, session) {

    # Stats
    output$total_tests <- renderText({
      nrow(app_state$history)
    })

    output$avg_score <- renderText({
      if (nrow(app_state$history) == 0) return("--")
      paste0(round(mean(app_state$history$percentage), 1), "%")
    })

    output$best_theme <- renderText({
      if (nrow(app_state$history) == 0) return("--")
      avg_by_theme <- aggregate(percentage ~ theme, data = app_state$history, FUN = mean)
      avg_by_theme$theme[which.max(avg_by_theme$percentage)]
    })

    # Navigation vers quiz
    observeEvent(input$start_python, { app_state$selected_theme <- "Python" })
    observeEvent(input$start_sql, { app_state$selected_theme <- "SQL" })
    observeEvent(input$start_git, { app_state$selected_theme <- "Git" })
    observeEvent(input$start_api, { app_state$selected_theme <- "API REST" })
  })
}
