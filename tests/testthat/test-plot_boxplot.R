test_that("check boxplot plot", {
  p <- plot_boxplot(iris, "Sepal.Length", "Species")

  expect_s3_class(p, "ggplot")
  expect_error(print(plot_boxplot(iris, "not_a_column")))
})
