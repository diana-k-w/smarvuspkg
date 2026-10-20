test_that("check histogram plot", {
  p <- plot_histogram(iris, "Sepal.Length", bins = 15)

  expect_s3_class(p, "ggplot")
  expect_error(print(plot_histogram(iris, "not_a_column")))
})
