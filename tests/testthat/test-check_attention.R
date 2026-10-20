test_that("check attention works", {
  df <- data.frame(q1 = c(1, 3, 2), q2 = c(5, 5, 4))

  result <- check_attention(df, checks = c(q1 = 1, q2 = 5))
  expected <- c(TRUE, FALSE, FALSE)
  expect_equal(result, expected)
})
