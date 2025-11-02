#' Run the COVID Shiny App
#'
#' This function launches the Shiny app included in the isoYangApp package.
#' @export
run_my_app <- function() {
  app_dir <- system.file("app", package = "isoYangApp")
  if (app_dir == "") {
    stop("No Shiny app found in this package. Please check inst/app directory.")
  }
  shiny::runApp(app_dir, display.mode = "normal")
}
