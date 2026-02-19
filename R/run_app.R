#' Run the packaged k-means Shiny app
#'
#' @return Runs the app; called for side effects.
#' @export
run_kmeans_app <- function() {
  if (!requireNamespace("shiny", quietly = TRUE)) {
    stop("Package 'shiny' is required to run the app. Install it with install.packages('shiny').")
  }
  app_dir <- system.file("shiny", "kmeans-app", package = "kmeansbeth")
  if (app_dir == "") stop("Could not find app directory. Is the package installed?")
  shiny::runApp(app_dir, display.mode = "normal")
}
