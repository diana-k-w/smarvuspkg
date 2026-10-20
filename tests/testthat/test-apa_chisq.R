test_that("writes correct sentence", {
  df <- data.frame(
    group = c(rep("A", 30), rep("B", 30)),
    answer = c(rep("Yes", 20), rep("No", 10), rep("Yes", 10), rep("No", 20))
  )
  result <- apa_chisq(df, "answer")

  expect_match(result, "goodness-of-fit")
  expect_match(result, "χ²(1, N = 60) = 0.00", fixed = TRUE)
  expect_match(result, "p = 1.000", fixed = TRUE)
})
