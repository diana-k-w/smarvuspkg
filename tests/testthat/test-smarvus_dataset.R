test_that("data available", {
  data("smarvus")

  expect_true( exists("smarvus") )
  expect_equal(ncol(smarvus), 787)
  expect_equal(nrow(smarvus), 12570)
  expect_true(is.factor(smarvus$age))
})
