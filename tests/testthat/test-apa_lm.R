test_that("writes correct sentence", {
  result <- apa_lm(mtcars, "mpg", c("wt", "hp"))

  expect_match(result, "linear regression")
  expect_match(result, "F(2, 29)", fixed = TRUE)
  expect_match(result, "p < .001", fixed = TRUE)
})

test_that("writes correct sentence with dv", {
  result <- apa_lm(mtcars, "mpg", c("wt", "hp"), dv = "fuel economy")

  expect_match(result, "linear regression")
  expect_match(result, "fuel economy")
  expect_match(result, "F(2, 29)", fixed = TRUE)
  expect_match(result, "p < .001", fixed = TRUE)
})
