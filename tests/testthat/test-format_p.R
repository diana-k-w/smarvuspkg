test_that("correct p formatting", {
  x <- c(0.0004)

  result <- format_p(x)
  expected <- "< .001"
  expect_equal(result, expected)
})

test_that("correct p formatting", {
  x <- c(0.043)

  result <- format_p(x)
  expected <- "= .043"
  expect_equal(result, expected)
})
