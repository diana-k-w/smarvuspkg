test_that("writes correct sentence", {
  result <- apa_robust(mtcars, "mpg", c("wt", "hp"))

  expect_match(result, "robust linear regression")
  expect_match(result, "p < .001", fixed = TRUE)
})
