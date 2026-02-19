test_that("kmeans_clusters returns expected structure", {
  res <- kmeans_clusters(iris, "Sepal.Length", "Sepal.Width", centers = 3)
  expect_true(is.list(res))
  expect_true(all(c("data", "kmeans") %in% names(res)))
  expect_true(is.data.frame(res$data))
  expect_equal(ncol(res$data), 2)
  expect_s3_class(res$kmeans, "kmeans")
  expect_equal(length(res$kmeans$cluster), nrow(iris))
  expect_equal(nrow(res$kmeans$centers), 3)
})

test_that("kmeans_clusters errors on missing columns", {
  expect_error(kmeans_clusters(iris, "NOPE", "Sepal.Width", 3), "xcol not found")
  expect_error(kmeans_clusters(iris, "Sepal.Length", "NOPE", 3), "ycol not found")
})

test_that("kmeans_clusters errors on non-numeric columns", {
  expect_error(kmeans_clusters(iris, "Species", "Sepal.Width", 3), "must be numeric")
})

test_that("plot_kmeans validates input", {
  expect_error(plot_kmeans(list()), "output of kmeans_clusters")
})

test_that("plot_kmeans runs without error for valid input", {
  res <- kmeans_clusters(iris, "Sepal.Length", "Sepal.Width", centers = 3)
  expect_silent(plot_kmeans(res))
})
