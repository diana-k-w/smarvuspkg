test_that("correct frequency table", {
  df <- data.frame(directions = c("right", "right", "left", "right", NA))

  result <- freq_table(df, "directions")
  expected <- data.frame(level = c("left", "right"),
                           n = c(1, 3),
                           percent = c(25, 75))
  expect_equal(result, expected)
})
