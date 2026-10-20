test_that("find mode", {
  x <- c(3, 4, 4, 5)

  result <- find_mode(x)
  expected <- 4
  expect_equal(result, expected)
})

test_that("find multiple modes", {
  x <- c(3, 4, 4, 5, 5, 7)

  result <- find_mode(x)
  expected <- c(4, 5)
  expect_equal(result, expected)
})

test_that("find_mode ignores NA", {
  x <- c(2, 2, 3, NA, NA, NA)

  expect_equal(find_mode(x), 2)
})
