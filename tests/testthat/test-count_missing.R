test_that("correct missing count", {
  df <- data.frame(age = c("18", NA, "58", "43"), answers = c("Yes", "No", NA, "No"))

  result <- count_missing(df)
  expected <- data.frame(column = c("age", "answers"),
                         n_missing = c(1, 1),
                         percent_missing = c(25, 25))
    expect_equal(result, expected)
})
