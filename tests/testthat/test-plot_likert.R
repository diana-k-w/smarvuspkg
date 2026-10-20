test_that("plot_likert gives an error for a missing item column", {
  df <- data.frame(answers = c(1, 1, 3, 5))

  expect_error(plot_likert(df, "not_a_column"), "not found")
})

test_that("plot_likert gives an error for a missing group column", {
  df <- data.frame(answers = c(1, 1, 3, 5))

  expect_error(plot_likert(df, "answers", group = "not_a_column"), "not found")
})
