test_that("apa_t_test writes the correct sentence", {
  automatic <- mtcars$mpg[mtcars$am == 0]
  manual    <- mtcars$mpg[mtcars$am == 1]

  result <- apa_t_test(automatic, manual)

  expect_match(result, "independent-samples")
  expect_match(result, "p = .001", fixed = TRUE)
})
