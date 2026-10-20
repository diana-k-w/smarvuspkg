test_that("writes correct sentence", {
  result <- apa_posthoc(iris, "Sepal.Length", "Species")

  expect_match(result, "Post hoc comparisons")
  expect_match(result, "Tukey HSD")
  expect_match(result, "p < .001", fixed = TRUE)
})

test_that("writes correct sentence different method", {
  result <- apa_posthoc(iris, "Sepal.Length", "Species", method = "bonferroni")

  expect_match(result, "Post hoc comparisons")
  expect_match(result, "bonferroni adjustment")
  expect_match(result, "p < .001", fixed = TRUE)
})
