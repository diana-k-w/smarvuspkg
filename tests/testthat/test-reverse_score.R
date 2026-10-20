test_that("correct reverse scoring", {
  df <- data.frame(q1 = c(1, 3, NA))

  result <- reverse_score(df, "q1", min = 1, max = 5)
  expected <- data.frame(q1 = c(1, 3, NA),
                         q1_r = c(5, 3, NA))
  expect_equal(result, expected)
})

test_that("different min and max", {
  df <- data.frame(q1 = c(1, 3, NA, 8))

  result <- reverse_score(df, "q1", min = 0, max = 10)
  expected <- data.frame(q1 = c(1, 3, NA, 8),
                         q1_r = c(9, 7, NA, 2))
  expect_equal(result, expected)
})
