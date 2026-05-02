# ============================================================
# Module Results - Historique des resultats
# ============================================================

mod_results_ui <- function(id) {
  ns <- NS(id)
  tagList(
    div(class = "results-page",
      h2(class = "section-title", icon("chart-bar"), " Historique de vos resultats"),

      # Summary cards
      div(class = "summary-cards",
        div(class = "summary-card",
          div(class = "summary-icon", icon("clipboard-check")),
          div(class = "summary-info",
            span(class = "summary-value", textOutput(ns("total_count"), inline = TRUE)),
            span(class = "summary-label", "Tests passes")
          )
        ),
        div(class = "summary-card",
          div(class = "summary-icon", icon("percentage")),
          div(class = "summary-info",
            span(class = "summary-value", textOutput(ns("avg_pct"), inline = TRUE)),
            span(class = "summary-label", "Score moyen")
          )
        ),
        div(class = "summary-card",
          div(class = "summary-icon", icon("check-double")),
          div(class = "summary-info",
            span(class = "summary-value", textOutput(ns("pass_count"), inline = TRUE)),
            span(class = "summary-label", "Tests reussis")
          )
        ),
        div(class = "summary-card",
          div(class = "summary-icon", icon("times-circle")),
          div(class = "summary-info",
            span(class = "summary-value", textOutput(ns("fail_count"), inline = TRUE)),
            span(class = "summary-label", "Tests echoues")
          )
        )
      ),

      # Performance chart
      div(class = "chart-container",
        h3(icon("chart-line"), " Performance par theme"),
        uiOutput(ns("perf_chart_ui"))
      ),

      # History table
      div(class = "history-table-container",
        h3(icon("list"), " Historique detaille"),
        uiOutput(ns("history_table"))
      ),

      # Action
      div(class = "results-actions", style = "margin-top: 20px;",
        actionButton(ns("go_home"), "Nouveau test",
          class = "btn-start btn-python", icon = icon("play"))
      )
    )
  )
}

mod_results_server <- function(id, app_state) {
  moduleServer(id, function(input, output, session) {

    output$total_count <- renderText({
      nrow(app_state$history)
    })

    output$avg_pct <- renderText({
      if (nrow(app_state$history) == 0) return("--")
      paste0(round(mean(app_state$history$percentage), 1), "%")
    })

    output$pass_count <- renderText({
      if (nrow(app_state$history) == 0) return("0")
      sum(app_state$history$status == "Reussi")
    })

    output$fail_count <- renderText({
      if (nrow(app_state$history) == 0) return("0")
      sum(app_state$history$status == "Echoue")
    })

    # Graphique de performance (conditional rendering)
    output$perf_chart_ui <- renderUI({
      if (nrow(app_state$history) == 0) {
        return(div(style = "text-align:center; padding:40px 0; color:#8892b0; font-size:1.2rem; font-weight:600;",
          icon("chart-line", style = "font-size:2rem; margin-bottom:10px; display:block;"),
          "Aucun test complete pour le moment"
        ))
      }
      plotOutput(session$ns("perf_chart"), height = "300px")
    })

    output$perf_chart <- renderPlot({
      req(nrow(app_state$history) > 0)

      avg_by_theme <- aggregate(percentage ~ theme, data = app_state$history, FUN = mean)
      colors <- sapply(avg_by_theme$theme, get_theme_color)

      par(bg = "#1a1a2e", col.axis = "#8892b0", col.lab = "white",
        col.main = "white", mar = c(4, 4, 2, 1))

      bp <- barplot(
        avg_by_theme$percentage,
        names.arg = avg_by_theme$theme,
        col = colors,
        border = NA,
        ylim = c(0, 100),
        main = "",
        ylab = "Score moyen (%)",
        las = 1
      )

      # Ligne seuil 70%
      abline(h = 70, col = "#fdcb6e", lty = 2, lwd = 2)
      text(max(bp) + 0.5, 72, "Seuil 70%", col = "#fdcb6e", cex = 0.9, pos = 4)

      # Valeurs sur les barres
      text(bp, avg_by_theme$percentage + 3,
        paste0(round(avg_by_theme$percentage, 1), "%"),
        col = "white", font = 2, cex = 1.1)
    })

    # Tableau historique
    output$history_table <- renderUI({
      if (nrow(app_state$history) == 0) {
        return(div(class = "empty-state",
          icon("inbox", class = "empty-icon"),
          p("Aucun test complete pour le moment."),
          p("Retournez a l'accueil pour commencer un quiz !")
        ))
      }

      # Construire le tableau HTML
      h <- app_state$history
      rows <- lapply(seq_len(nrow(h)), function(i) {
        status_class <- ifelse(h$status[i] == "Reussi", "status-pass", "status-fail")
        tags$tr(
          tags$td(h$theme[i]),
          tags$td(h$date[i]),
          tags$td(h$score[i]),
          tags$td(paste0(h$percentage[i], "%")),
          tags$td(class = status_class, h$status[i])
        )
      })

      div(class = "custom-table",
        tags$table(class = "history-tbl",
          tags$thead(
            tags$tr(
              tags$th("Theme"),
              tags$th("Date"),
              tags$th("Score"),
              tags$th("Pourcentage"),
              tags$th("Statut")
            )
          ),
          tags$tbody(rows)
        )
      )
    })

    # Navigation
    observeEvent(input$go_home, {
      app_state$current_page <- "home"
      app_state$selected_theme <- NULL
    })
  })
}
