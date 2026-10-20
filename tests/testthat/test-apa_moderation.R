test_that("writes correct sentence", {
  result <- apa_moderation(mtcars, "mpg", "wt", "hp")

  expect_match(result, "moderation analysis")
  expect_match(result, "moderated")
  expect_match(result, "p < .001", fixed = TRUE)
})
