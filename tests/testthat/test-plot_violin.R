test_that("check violin plot", {
  p <- plot_violin(iris, "Sepal.Length", "Species")

  expect_s3_class(p, "ggplot")
  expect_error(print(plot_violin(iris, "not_a_column")))
})
