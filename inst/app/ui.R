library(shiny)
library(bslib)
library(DT)

ui <- fluidPage(
  theme = bs_theme(version = 4, bootswatch = "flatly"),
  titlePanel("US COVID-19 Explorer (NYT Data)"),
  sidebarLayout(
    sidebarPanel(
      selectInput("state", "State", choices = NULL),
      radioButtons("metric", "Metric",
                   choices = c("Daily Cases" = "daily_cases",
                               "Daily Deaths" = "daily_deaths"),
                   inline = TRUE)
    ),
    mainPanel(
      plotOutput("trend", height = 300),
      DTOutput("tbl"),
      textOutput("summary")
    )
  )
)
