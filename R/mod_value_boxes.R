#' Value boxes module: unique codes and total activity
#'
#' @param id Module id.
#' @noRd
#' @import shiny
#' @import bslib
#' @import bsicons
#' @importFrom plotly plotlyOutput
mod_value_boxes_ui <- function(id) {
  ns <- NS(id)

  layout_columns(
    height = "20%",
    value_box(
      title = "Selected codes with usage data in England",
      value = textOutput(ns("unique_codes")),
      showcase = bs_icon("file-earmark-medical")
    ),
    value_box(
      title = "Total recorded events in England",
      value = textOutput(ns("total_activity")),
      showcase = plotlyOutput(ns("sparkline"))
    )
  )
}

#' Value boxes module server
#'
#' @param id Module id.
#' @param filtered_data Reactive returning the filtered usage data.
#' @noRd
#' @import shiny
#' @importFrom scales comma
#' @importFrom plotly renderPlotly
mod_value_boxes_server <- function(id, filtered_data) {
  moduleServer(id, function(input, output, session) {
    output$unique_codes <- renderText({
      scales::comma(length(unique(filtered_data()$code)))
    })

    output$total_activity <- renderText({
      scales::comma(sum(filtered_data()$usage, na.rm = TRUE))
    })

    output$sparkline <- renderPlotly({
      filtered_data() |>
        plot_sparkline()
    })
  })
}
