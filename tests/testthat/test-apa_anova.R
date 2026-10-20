test_that("writes correct sentence", {
  result <- apa_anova(iris, "Sepal.Length", "Species")

  expect_match(result, "one-way ANOVA")
  expect_match(result, "3 groups")
  expect_match(result, "F(2, 147)", fixed = TRUE)
  expect_match(result, "p < .001", fixed = TRUE)
})
