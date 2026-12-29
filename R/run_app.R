#' Run the OpenCodeCounts [dashboard](https://opencodecounts.net) locally
#'
#' The dashboard is a Shiny app.
#'
#' @export
run_app <- function() {
  ensure_app_datasets_cached()

  shiny::addResourcePath(
    "www",
    system.file("shiny/www", package = "opencodecounts")
  )

  shiny::shinyApp(
    ui = app_ui,
    server = app_server
  )
}
