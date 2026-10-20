test_that("check counts bar chart plot", {
  p <- plot_counts(iris, "Species")

  expect_s3_class(p, "ggplot")
  expect_error(print(plot_counts(iris, "not_a_column")))
})
