test_that("writes correct sentence", {
  result <- apa_factorial(mtcars, "mpg", "cyl", "am")

  expect_match(result, "two-way factorial ANOVA")
  expect_match(result, "F(2, 26) = 22.32", fixed = TRUE)
  expect_match(result, "p < .001", fixed = TRUE)
})
