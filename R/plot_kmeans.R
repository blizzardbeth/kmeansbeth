#' Plot k-means clustering result for 2D data
#'
#' @param clustered Output from [kmeansbeth::kmeans_clusters()].
#' @param palette A vector of colors used for clusters.
#' @param point_cex Point size for observations.
#' @param center_cex Point size for centers.
#' @param ... Additional arguments passed to [graphics::plot()].
#'
#' @return Invisibly returns NULL. Called for its side effect (a plot).
#'
#' @examples
#' clustered <- kmeans_clusters(iris, "Sepal.Length", "Sepal.Width", 3)
#' plot_kmeans(clustered)
#'
#' @export
plot_kmeans <- function(
    clustered,
    palette = c("#E41A1C", "#377EB8", "#4DAF4A", "#984EA3",
                "#FF7F00", "#FFFF33", "#A65628", "#F781BF", "#999999"),
    point_cex = 3,
    center_cex = 4,
    ...
) {
  if (!is.list(clustered) || is.null(clustered$data) || is.null(clustered$kmeans)) {
    stop("clustered must be the output of kmeans_clusters()")
  }

  d <- clustered$data
  km <- clustered$kmeans

  grDevices::palette(palette)
  graphics::par(mar = c(5.1, 4.1, 0, 1))

  graphics::plot(
    d,
    col = km$cluster,
    pch = 20,
    cex = point_cex,
    ...
  )
  graphics::points(km$centers, pch = 4, cex = center_cex, lwd = 4)
  invisible(NULL)
}
