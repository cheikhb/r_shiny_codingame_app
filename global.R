# ============================================================
# global.R - Configuration globale
# ============================================================

library(shiny)
library(shinyjs)
library(bslib)
library(htmltools)

# Charger les banques de questions
source("data/python_questions.R")
source("data/sql_questions.R")
source("data/git_questions.R")
source("data/api_questions.R")

# Charger les modules
source("R/utils.R")
source("R/mod_home.R")
source("R/mod_quiz.R")
source("R/mod_results.R")

# Toutes les questions regroupees
all_questions <- c(python_questions, sql_questions, git_questions, api_questions)

# Constantes
QUESTIONS_PER_TEST <- 10
PASS_THRESHOLD <- 70  # en %
