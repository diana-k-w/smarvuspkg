test_that("check scatterplot", {
  p <- plot_scatter(iris, "Sepal.Length", "Petal.Length")

  expect_s3_class(p, "ggplot")
  expect_error(print(plot_scatter(iris, "not_a_column")))
})
