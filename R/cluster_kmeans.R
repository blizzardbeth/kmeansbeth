#' Run k-means clustering on two columns of a data frame
#'
#' @param data A data.frame.
#' @param xcol Name of x column (string).
#' @param ycol Name of y column (string).
#' @param centers Number of clusters (integer >= 1).
#' @param ... Additional arguments passed to [stats::kmeans()].
#'
#' @return A list with:
#' \describe{
#'   \item{data}{A 2-column numeric data.frame used for clustering.}
#'   \item{kmeans}{The kmeans object returned by [stats::kmeans()].}
#' }
#'
#' @examples
#' res <- kmeans_clusters(iris, "Sepal.Length", "Sepal.Width", centers = 3)
#' head(res$kmeans$cluster)
#'
#' @export
kmeans_clusters <- function(data, xcol, ycol, centers = 3, ...) {
  stopifnot(is.data.frame(data))
  stopifnot(is.character(xcol), length(xcol) == 1)
  stopifnot(is.character(ycol), length(ycol) == 1)

  if (!xcol %in% names(data)) stop("xcol not found in data: ", xcol)
  if (!ycol %in% names(data)) stop("ycol not found in data: ", ycol)

  d <- data[, c(xcol, ycol), drop = FALSE]

  # Convert factors/characters to numeric safely? For this assignment, enforce numeric:
  if (!is.numeric(d[[1]]) || !is.numeric(d[[2]])) {
    stop("Selected columns must be numeric. Got: ",
         class(d[[1]])[1], " and ", class(d[[2]])[1])
  }

  centers <- as.integer(centers)
  if (is.na(centers) || centers < 1) stop("centers must be an integer >= 1")

  km <- stats::kmeans(d, centers = centers, ...)
  list(data = d, kmeans = km)
}
