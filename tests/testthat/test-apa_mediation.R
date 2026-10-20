test_that("writes correct sentence", {
  result <- apa_mediation(mtcars, "wt", "hp", "mpg")

  expect_match(result, "mediation analysis")
  expect_match(result, "mediated the relationship")
  expect_match(result, "p < .001", fixed = TRUE)
})
