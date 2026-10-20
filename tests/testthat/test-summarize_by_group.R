test_that("check grouped summaries", {
  df <- data.frame(score = c(2, 4, 6, 10, 20, 30),
                   group = c("x", "x", "x", "y", "y", "y"))

  result <- summarize_by_group(df, "score", "group")
  expected <- data.frame( group = c("x", "y"),
                          n = c(3, 3),
                          mean = c(4, 20),
                          median = c(4, 20),
                          sd = c(2, 10))
  expect_equal(result, expected)
})
