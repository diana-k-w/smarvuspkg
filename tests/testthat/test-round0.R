test_that("defaults", {
  x <- c(2.89)

  result <- round0(x)
  expected <- "3"
  expect_equal(result, expected)
})

test_that("digits", {
  x <- c(2.89)

  result <- round0(x, digits = 1)
  expected <- "2.9"
  expect_equal(result, expected)
})
