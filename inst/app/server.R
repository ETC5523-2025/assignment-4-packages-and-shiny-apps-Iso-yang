server <- function(input, output, session){

  observe({
    updateSelectInput(session, "state", choices = sort(unique(processed$state)))
  })

  filtered <- reactive({
    req(input$state)
    processed[processed$state == input$state, ]
  })

  output$trend <- renderPlot({
    d <- filtered()
    plot(d$date, d[[input$metric]],
         type = "l",
         main = paste(input$state, input$metric),
         xlab = "Date", ylab = input$metric)
  })

  output$tbl <- renderDT(filtered())

  output$summary <- renderText({
    d <- filtered()
    paste("Rows:", nrow(d),
          "| Peak daily cases:", max(d$daily_cases, na.rm = TRUE),
          "| Peak daily deaths:", max(d$daily_deaths, na.rm = TRUE))
  })
}
