test_that("check variables converted to numeric", {
  df <- data.frame(answers = c("5", "Not administered", "3"))

  result <- convert_numeric(df, "answers")
  expected <- data.frame(answers = c(5, NA, 3))
  expect_equal(result, expected)
})
