test_that("filter_valid keeps only complete, eligible respondents", {
  df <- data.frame(
    progress = c(32, 50, 100, 100),
    eligibility_ug = c("Yes", "No", "No", "Yes"),
    eligibility_stats = c("Yes", "No", "Yes", "Yes")
  )

  result <- filter_valid(df, attention = FALSE)
  expected <- df[4, ]

  expect_equal(result, expected)
})
