test_that("check grouped means plot", {
  p <- plot_means(iris, "Sepal.Length", "Species")

  expect_s3_class(p, "ggplot")
  expect_error(print(plot_means(iris, "not_a_column")))
})
