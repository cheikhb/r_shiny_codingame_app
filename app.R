# ============================================================
# app.R - Application Principale CodinGame Quiz
# ============================================================

source("global.R")

# ---- UI ----
ui <- tagList(
  useShinyjs(),
  tags$head(
    tags$link(rel = "stylesheet", href = "styles.css"),
    tags$link(
      rel = "stylesheet",
      href = "https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
    ),
    tags$title("CodinGame Quiz - Testez vos competences"),
    tags$meta(name = "description",
      content = "Application de quiz technique inspiree de CodinGame. Testez vos competences en Python, SQL, Git et API REST."),
    tags$meta(name = "viewport", content = "width=device-width, initial-scale=1")
  ),
  navbarPage(
    title = div(icon("code"), "CodinGame Quiz"),
    id = "main_nav",
    theme = bs_theme(
      bg = "#0a0a1a",
      fg = "#e6e6fa",
      primary = "#00b894",
      base_font = font_google("Inter"),
      code_font = font_google("JetBrains Mono")
    ),

    # -- Onglet Accueil --
    tabPanel(
      title = "Accueil",
      value = "home",
      icon = icon("home"),
      mod_home_ui("home_mod")
    ),

    # -- Onglet Quiz --
    tabPanel(
      title = "Quiz",
      value = "quiz",
      icon = icon("question-circle"),
      mod_quiz_ui("quiz_mod")
    ),

    # -- Onglet Resultats --
    tabPanel(
      title = "Resultats",
      value = "results",
      icon = icon("chart-bar"),
      mod_results_ui("results_mod")
    )
  )
)

# ---- Server ----
server <- function(input, output, session) {

  # State global partage entre modules
  app_state <- reactiveValues(
    selected_theme = NULL,
    current_page = "home",
    history = data.frame(
      theme = character(),
      date = character(),
      score = character(),
      percentage = numeric(),
      status = character(),
      stringsAsFactors = FALSE
    )
  )

  # Modules
  mod_home_server("home_mod", app_state)
  mod_quiz_server("quiz_mod", app_state, all_questions)
  mod_results_server("results_mod", app_state)

  # Navigation automatique quand un theme est selectionne
  observeEvent(app_state$selected_theme, {
    req(app_state$selected_theme)
    updateNavbarPage(session, "main_nav", selected = "quiz")
  })

  # Navigation vers l'accueil
  observeEvent(app_state$current_page, {
    if (!is.null(app_state$current_page) && app_state$current_page == "home") {
      updateNavbarPage(session, "main_nav", selected = "home")
    }
  })
}

# ---- Run App ----
shinyApp(ui = ui, server = server)
