#' Independent-samples t-test
#'
#' Compares the mean of a variable between two groups.
#'
#' @param data A data frame.
#' @param var Name of the numeric column to compare, as a string.
#' @param group Name of the column with the two groups, as a string.
#'
#' @returns The t-test result, as returned by [stats::t.test()].
#' @export
#'
#' @examples
#' test_t(mtcars, "mpg", "am")
test_t <- function(data, var, group) {
  f <- as.formula(paste(var, "~", group))
  t.test(f, data = data)
}

#' Paired-samples t-test
#'
#' Compares the mean of two variables measured on the same respondents.
#'
#' @param data A data frame.
#' @param var1 Name of the first numeric column, as a string.
#' @param var2 Name of the second numeric column, as a string.
#'
#' @returns The t-test result, as returned by [stats::t.test()].
#' @export
#'
#' @examples
#' df <- data.frame(before = c(5, 6, 7, 8, 9), after = c(6, 7, 9, 8, 11))
#' test_t_paired(df, "before", "after")
test_t_paired <- function(data, var1, var2) {
  t.test(data[[var1]], data[[var2]], paired = TRUE)
}

#' One-way ANOVA
#'
#' Tests whether the mean of a variable differs across three or more groups.
#'
#' @param data A data frame.
#' @param var Name of the numeric column, as a string.
#' @param group Name of the column with the groups, as a string.
#'
#' @returns The ANOVA table, from [stats::aov()].
#' @export
#'
#' @examples
#' test_anova(iris, "Sepal.Length", "Species")
test_anova <- function(data, var, group) {
  f <- as.formula(paste(var, "~ factor(", group, ")"))
  summary(aov(f, data = data))
}

#' Two-way factorial ANOVA
#'
#' Tests the effect of two factors and their interaction on a numeric variable, using Type III sums of squares with sum-to-zero contrasts.
#'
#' @param data A data frame.
#' @param var Name of the numeric column, as a string.
#' @param factor1 Name of the first factor column, as a string.
#' @param factor2 Name of the second factor column, as a string.
#'
#' @returns A Type III ANOVA table, from [car::Anova()].
#' @export
#'
#' @examples
#' test_factorial(mtcars, "mpg", "cyl", "am")
test_factorial <- function(data, var, factor1, factor2) {
  data[[factor1]] <- factor(data[[factor1]])
  data[[factor2]] <- factor(data[[factor2]])

  contrasts <- list("contr.sum", "contr.sum")
  names(contrasts) <- c(factor1, factor2)

  f <- as.formula(paste(var, "~", factor1, "*", factor2))
  fit <- lm(f, data = data, contrasts = contrasts)
  car::Anova(fit, type = 3)
}

#' Post hoc comparisons
#'
#' Compares every pair of groups after an ANOVA, using Tukey's test or a p-value adjustment such as Bonferroni.
#'
#' @param data A data frame.
#' @param var Name of the numeric column, as a string.
#' @param group Name of the column with the groups, as a string.
#' @param method `"tukey"` (the default), or an adjustment method accepted by [stats::pairwise.t.test()], such as `"bonferroni"` or `"holm"`.
#'
#' @returns The pairwise comparison results.
#' @export
#'
#' @examples
#' test_posthoc(iris, "Sepal.Length", "Species")
#' test_posthoc(iris, "Sepal.Length", "Species", method = "bonferroni")
test_posthoc <- function(data, var, group, method = "tukey") {
  if (method == "tukey") {
    f <- as.formula(paste(var, "~ factor(", group, ")"))
    TukeyHSD(aov(f, data = data))
  } else {
    pairwise.t.test(data[[var]], data[[group]], p.adjust.method = method)
  }
}

#' Linear regression
#'
#' Fits a linear regression with one or more predictors.
#'
#' @param data A data frame.
#' @param outcome Name of the outcome column, as a string.
#' @param predictors Names of the predictor columns, as a character vector.
#'
#' @returns The model summary, from [stats::lm()]
#' @export
#'
#' @examples
#' test_lm(mtcars, "mpg", c("wt", "hp"))
test_lm <- function(data, outcome, predictors) {
  f <- as.formula(paste(outcome, "~", paste(predictors, collapse = " + ")))
  summary(lm(f, data = data))
}

#' Moderation analysis
#'
#' Tests whether a moderator changes the effect of a predictor on an outcome, by including their interaction in a linear model.
#'
#' @param data A data frame.
#' @param outcome Name of the outcome column, as a string.
#' @param predictor Name of the predictor column, as a string.
#' @param moderator Name of the moderator column, as a string.
#'
#' @returns The model summary, from [stats::lm()]. The interaction row shows the moderation effect.
#' @export
#'
#' @examples
#' test_moderation(mtcars, "mpg", "wt", "hp")
test_moderation <- function(data, outcome, predictor, moderator) {
  f <- as.formula(paste(outcome, "~", predictor, "*", moderator))
  summary(lm(f, data = data))
}

#' Mediation analysis
#'
#' Tests whether a mediator explains the effect of a predictor on an outcome, using three regressions.
#'
#' @param data The data frame.
#' @param x Name of the predictor column, as a string.
#' @param m Name of the mediator column, as a string.
#' @param y Name of the outcome column, as a string.
#'
#' @returns A list of three model summaries: `total` (x predicting y), `path a` (x predicting m) and `path b` (x and m predicting y). Respondents with missing values on any of the three variables are left out.
#' @export
#'
#' @examples
#' test_mediation(mtcars, "wt", "hp", "mpg")
test_mediation <- function(data, x, m, y) {
  data <- data[complete.cases(data[c(x, m, y)]), ]

  list(
    total  = summary(lm(as.formula(paste(y, "~", x)), data = data)),
    path_a = summary(lm(as.formula(paste(m, "~", x)), data = data)),
    path_b = summary(lm(as.formula(paste(y, "~", x, "+", m)), data = data))
  )
}

#' Chi-squared test
#'
#' With one variable, tests whether answers are spread evenly across categories (goodness of fit). With two variables, tests whether they are related (independence).
#'
#' @param data A data frame.
#' @param var1 Name of the first categorical column, as a string.
#' @param var2 Optional name of a second categorical column, as a string.
#'
#' @returns The test result, from [stats::chisq.test()].
#' @export
#'
#' @examples
#' df <- data.frame(
#' group = c(rep("A", 30), rep("B", 30)),
#' answer = c(rep("Yes", 20), rep("No", 10), rep("Yes", 10), rep("No", 20))
#' )
#' test_chisq(df, "answer")
#' test_chisq(df, "group", "answer")
test_chisq <- function(data, var1, var2 = NULL) {
  if (is.null(var2)) {
    chisq.test(table(data[[var1]]))
  } else {
    chisq.test(table(data[[var1]], data[[var2]]))
  }
}

#' Robust linear regression
#'
#' Fits a linear regression that is less affected by outliers, using [robustbase::lmrob()].
#'
#' @param data A data frame.
#' @param outcome Name of the outcome column, as a string.
#' @param predictors Names of the predictor columns, as a character vector.
#'
#' @returns The summary or the robust model.
#' @export
#'
#' @examples
#' test_robust(mtcars, "mpg", c("wt", "hp"))
test_robust <- function(data, outcome, predictors) {
  f <- as.formula(paste(outcome, "~", paste(predictors, collapse = " + ")))
  summary(robustbase::lmrob(f, data = data))
}

#' Check a robust regression model
#'
#' Draws diagnostic plots (diagnostic plots) for a robust regression model.
#'
#' @param data A data frame.
#' @param outcome Name of the outcome column, as a string.
#' @param predictors Names of the predictor columns, as a character vector.
#'
#' @returns No value is returned. The plots are drawn.
#' @export
#'
#' @examples
#' check_robust(mtcars, "mpg", c("wt", "hp"))
check_robust <- function(data, outcome, predictors) {
  f <- as.formula(paste(outcome, "~", paste(predictors, collapse = " + ")))
  fit <- robustbase::lmrob(f, data = data)

  old <- par(mfrow = c(2, 3))
  on.exit(par(old))
  plot(fit, which = 1:5)
}

#' Check a linear regression model
#'
#' Draws diagnostic plots (diagnostic plots) for a linear regression model.
#'
#' @param data A data frame.
#' @param outcome Name of the outcome column, as a string.
#' @param predictors Names of the predictor columns, as a character vector.
#'
#' @returns No value is returned. The plots are drawn.
#' @export
#'
#' @examples
#' check_lm(mtcars, "mpg", c("wt", "hp"))
check_lm <- function(data, outcome, predictors) {
  f <- as.formula(paste(outcome, "~", paste(predictors, collapse = " + ")))
  fit <- lm(f, data = data)

  old <- par(mfrow = c(2, 3))
  on.exit(par(old))
  plot(fit, which = 1:6)
}

#' Set contrast coding for a group variable
#'
#' Turns a column into a factor and applies the chosen contrast coding, for use in later regression or ANOVA models.
#'
#' @param data A data frame.
#' @param group Name of the group column, as a string.
#' @param type The coding to use: `"sum"` (the default), `"helmert"` or `"treatment"` (dummy coding).
#'
#' @returns The data frame with the group column converted to a factor with the chosen contrasts.
#' @export
#'
#' @examples
#' df <- set_contrasts(iris, "Species", type = "sum")
#' contrasts(df$Species)
set_contrasts <- function(data, group, type = "sum") {
  data[[group]] <- factor(data[[group]])
  k <- nlevels(data[[group]])

  contrasts(data[[group]]) <- switch(type,
                                     sum = contr.sum(k),
                                     helmert = contr.helmert(k),
                                     treatment = contr.treatment(k),
                                     stop("`type` must be 'sum', 'helmert' or 'treatment'.")
                                     )

  data
}
