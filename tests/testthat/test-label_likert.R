test_that("label_likert adds a labelled factor column", {
  df <- data.frame(q1 = c(1, 3, 5))
  answers <- c("Strongly disagree", "Disagree", "Neutral", "Agree", "Strongly agree")

  result <- label_likert(df, "q1", labels = answers)

  expected <- data.frame(q1 = c(1, 3, 5),
                         q1_label = factor(c("Strongly disagree", "Neutral", "Strongly agree"),
                                           levels = answers))
  expect_equal(result, expected)
})
