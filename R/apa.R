#' APA write-up for an independent samples t-test
#'
#' @description
#' Runs an independent-samples (Welch) t-test and writes an APA-formatted text in the following format:
#'
#' An independent-samples t-test was conducted to compare DV between LEVEL1 (M = MEAN1, SD = SD1) and LEVEL2 (M = MEAN2, SD = SD2). There was a significant (or non-significant) difference; t(DF) = TVALUE, p PVALUE.
#'
#' @param x A vector of the values for level 1.
#' @param y A vector of the values for level 2.
#' @param dv Name of the variable describing the DV in the output statement.
#' @param level1 Label describing level 1 in the output statement.
#' @param level2 Label describing level 2 in the output statement.
#'
#' @returns The write-up as text.
#' @export
#'
#' @examples
#' apa_t_test(mtcars$mpg[mtcars$am == 0], mtcars$mpg[mtcars$am == 1],
#' dv = "mpg", level1 = "automatic", level2 = "manual")
apa_t_test <- function(x, y,
                       dv = "the DV",
                       level1 = "level 1",
                       level2 = "level 2") {
  x <- x[!is.na(x)]
  y <- y[!is.na(y)]

  t_results <- t.test(x, y)

  template <- "An independent-samples t-test was conducted to compare {dv} between {level1} (M = {mean1}, SD = {sd1}) and {level2} (M = {mean2}, SD = {sd2}). There was a {non}significant difference; t({df}) = {t_value}, p {p_value}."

  glue::glue(
    template,
    mean1 = round0(mean(x), 1),
    sd1 = round0(sd(x), 1),
    mean2 = round0(mean(y), 1),
    sd2 = round0(sd(y), 1),
    non = ifelse(t_results$p.value < .05, "", "non-"),
    df = round0(t_results$parameter, 1),
    t_value = round0(t_results$statistic, 2),
    p_value = format_p(t_results$p.value)
  )
}

#'  APA write-up for a Paired-Samples T-Test
#'
#'  @description
#'  Runs a paired-samples t-test and writes an APA-formatted text in the following format:
#'
#'  A paired-samples t-test was conducted to compare DV between LEVEL1 (M = MEAN1, SD = SD1) and LEVEL2 (M = MEAN2, SD = SD2). There was a significant (or non-significant) difference; t(DF) = TVALUE, p PVALUE.
#'
#'
#' @param x  A vector of the values for level 1.
#' @param y A vector of the values for level 2.
#' @param dv Name of the variable describing the DV in the output statement.
#' @param level1 Label describing level 1 in the output statement.
#' @param level2 Label describing level 2 in the output statement.
#'
#' @returns The write-up as text.
#' @export
#'
#' @examples
#' df <- data.frame(before =c(5, 6, 7, 8, 9), after = c(6, 7, 9, 8, 11))
#' apa_t_pair(df$before, df$after, dv = "score",
#' level1 = "before", level2 = "after")
apa_t_pair <- function(x, y,
                       dv = "the DV",
                       level1 = "level 1",
                       level2 = "level 2") {
  # warn about identical values
  if (all(x == y)) {
    stop("x and y cannot be identical")
  }

  t_results <- t.test(x, y, paired = TRUE)

  template <- "A paired-samples t-test was conducted to compare {dv} between {level1} (M = {mean1}, SD = {sd1}) and {level2} (M = {mean2}, SD = {sd2}). There was a {non}significant difference; t({df}) = {t_value}, p {p_value}."

  glue::glue(
    template,
    mean1 = round0(mean(x), 1),
    sd1 = round0(sd(x), 1),
    mean2 = round0(mean(y), 1),
    sd2 = round0(sd(y), 1),
    non = ifelse(t_results$p.value < .05, "", "non-"),
    df = round0(t_results$parameter, 0),
    t_value = round0(t_results$statistic, 2),
    p_value = format_p(t_results$p.value)
  )
}

#' APA write-up for a one-way ANOVA
#'
#' @description
#' Runs a one-way ANOVA and writes an APA-formatted text in the following format:
#'
#' A one-way ANOVA was conducted to compare DV across K groups. There was a significant (or non-significant) effect of group; F(DF1, DF2) = FVALUE, p PVALUE.
#'
#'
#' @param data The data frame.
#' @param var Name of the numeric column, as a string.
#' @param group Name of the column with the groups, as a string.
#' @param dv Name of the variable to use in the sentence. Defaults to `the DV`.
#'
#' @returns The write-up as text.
#' @export
#'
#' @examples
#' apa_anova(iris, "Sepal.Length", "Species")
apa_anova <- function(data, var, group, dv = "the DV") {
  data <- data[!is.na(data[[var]]) & !is.na(data[[group]]), ]

  f <- as.formula(paste(var, "~ factor(", group, ")"))
  tab <- summary(aov(f, data = data))[[1]]

  template <- "A one-way ANOVA was conducted to compare {dv} across {k} groups. There was a {non}significant effect of group; F({df1}, {df2}) = {f_value}, p {p_value}."

  glue::glue(
    template,
    k       = length(unique(data[[group]])),
    non     = ifelse(tab[1, "Pr(>F)"] < .05, "", "non-"),
    df1     = round0(tab[1, "Df"], 0),
    df2     = round0(tab[2, "Df"], 0),
    f_value = round0(tab[1, "F value"], 2),
    p_value = format_p(tab[1, "Pr(>F)"])
  )
}

#' APA write-up for a linear regression
#'
#' @description
#' Fits a linear regression and writes the results in APA style in the following format:
#'
#' A linear regression was conducted to predict DV from PREDS. The model was significant (or non-significant); F(DF1, DF2) = FVALUE, p PVALUE, R-squared = R2.
#'
#'
#' @param data The data frame.
#' @param outcome Name of the outcome column, as a string.
#' @param predictors Names of the predictor columns, as a character vector.
#' @param dv A readable name for the outcome, used in the sentence. Defaults to `outcome`.
#'
#' @returns The write-up as text.
#' @export
#'
#' @examples
#' apa_lm(mtcars, "mpg", c("wt", "hp"))
#' apa_lm(mtcars, "mpg", c("wt", "hp"), dv = "fuel economy")
apa_lm <- function(data, outcome, predictors, dv = "the outcome") {
  f <- as.formula(paste(outcome, "~", paste(predictors, collapse = " + ")))
  s <- summary(lm(f, data = data))
  fs <- s$fstatistic
  p <- unname(pf(fs[1], fs[2], fs[3], lower.tail = FALSE))

  template <- "A linear regression was conducted to predict {dv} from {preds}. The model was {non}significant; F({df1}, {df2}) = {f_value}, p {p_value}, R-squared = {r2}."

  glue::glue(
    template,
    preds   = paste(predictors, collapse = ", "),
    non     = ifelse(p < .05, "", "non-"),
    df1     = round0(fs[2], 0),
    df2     = round0(fs[3], 0),
    f_value = round0(fs[1], 2),
    p_value = format_p(p),
    r2      = round0(s$r.squared, 2)
  )
}

#' APA write-up for a moderation analysis
#'
#' @description
#' Tests whether a moderator changes the effect of a predictor on an outcome and writes the result in APA style in the following format:
#'
#' A moderation analysis was conducted to test whether MODERATOR moderated the effect of PREDICTOR on DV. The interaction was significant (or non-significant); b = B, t(DF) = TVALUE, p PVALUE.
#'
#'
#' @param data The data frame.
#' @param outcome Name of the outcome column, as a string.
#' @param predictor Name of the predictor column, as a string.
#' @param moderator Name of the moderator column, as a string.
#' @param dv A readable name for the outcome, used in the sentence. Defaults to `outcome`.
#'
#' @returns The write-up as text.
#' @export
#'
#' @examples
#' apa_moderation(mtcars, "mpg", "wt", "hp")
apa_moderation <- function(data, outcome, predictor, moderator,
                           dv = outcome) {
  f <- as.formula(paste(outcome, "~", predictor, "*", moderator))
  fit <- lm(f, data = data)
  s <- summary(fit)$coefficients
  term <- paste(predictor, moderator, sep = ":")

  template <- "A moderation analysis was conducted to test whether {moderator} moderated the effect of {predictor} on {dv}. The interaction was {non}significant; b = {b}, t({df}) = {t_value}, p {p_value}."

  glue::glue(
    template,
    non     = ifelse(s[term, "Pr(>|t|)"] < .05, "", "non-"),
    b       = round0(s[term, "Estimate"], 2),
    df      = round0(fit$df.residual, 0),
    t_value = round0(s[term, "t value"], 2),
    p_value = format_p(s[term, "Pr(>|t|)"])
  )
}

#' APA write-up for a mediation analysis
#'
#' @description
#' Tests whether a mediator explains the effect of a predictor on an outcome and writes the four paths in APA style (see [test_mediation()]) in the following format:
#'
#' A mediation analysis was conducted to test whether MLABEL mediated the relationship between XLABEL and YLABEL. The total effect of XLABEL on YLABEL was significant (or non-significant) (b = BC, p PC). The effect of XLABEL on MLABEL was significant (or non-significant) (b = BA, p PA), and the effect of MLABEL on YLABEL, controlling for XLABEL, was significant (or non-significant) (b = BB, p PB). The direct effect of XLABEL on YLABEL was significant (or non-significant) (b = BD, p PD).
#'
#'
#' @param data The data frame.
#' @param x Name of the predictor column, as a string.
#' @param m Name of the mediator column, as a string.
#' @param y Name of the outcome column, as a string.
#' @param x_label A readable name for the predictor, used in the sentence.
#' @param m_label A readable name for the mediator, used in the sentence.
#' @param y_label A readable name for the outcome, used in the sentence.
#'
#' @returns The write-up as text.
#' @export
#'
#' @examples
#' apa_mediation(mtcars, "wt", "hp", "mpg")
apa_mediation <- function(data, x, m, y,
                          x_label = x, m_label = m, y_label = y) {
  data <- data[complete.cases(data[c(x, m, y)]), ]

  fit_c <- summary(lm(as.formula(paste(y, "~", x)), data = data))$coefficients
  fit_a <- summary(lm(as.formula(paste(m, "~", x)), data = data))$coefficients
  fit_b <- summary(lm(as.formula(paste(y, "~", x, "+", m)), data = data))$coefficients

  template <- "A mediation analysis was conducted to test whether {m_label} mediated the relationship between {x_label} and {y_label}. The total effect of {x_label} on {y_label} was {non_c}significant (b = {b_c}, p {p_c}). The effect of {x_label} on {m_label} was {non_a}significant (b = {b_a}, p {p_a}), and the effect of {m_label} on {y_label}, controlling for {x_label}, was {non_b}significant (b = {b_b}, p {p_b}). The direct effect of {x_label} on {y_label} was {non_d}significant (b = {b_d}, p {p_d})."

  glue::glue(
    template,
    non_c = ifelse(fit_c[x, "Pr(>|t|)"] < .05, "", "non-"),
    b_c   = round0(fit_c[x, "Estimate"], 2),
    p_c   = format_p(fit_c[x, "Pr(>|t|)"]),
    non_a = ifelse(fit_a[x, "Pr(>|t|)"] < .05, "", "non-"),
    b_a   = round0(fit_a[x, "Estimate"], 2),
    p_a   = format_p(fit_a[x, "Pr(>|t|)"]),
    non_b = ifelse(fit_b[m, "Pr(>|t|)"] < .05, "", "non-"),
    b_b   = round0(fit_b[m, "Estimate"], 2),
    p_b   = format_p(fit_b[m, "Pr(>|t|)"]),
    non_d = ifelse(fit_b[x, "Pr(>|t|)"] < .05, "", "non-"),
    b_d   = round0(fit_b[x, "Estimate"], 2),
    p_d   = format_p(fit_b[x, "Pr(>|t|)"])
  )
}

#' APA write-up for a two-way factorial ANOVA
#'
#' @description
#' Runs a two-way factorial ANOVA (Type III sums of squares) and writes the two main effects and the interaction as a paragraph in APA style in the following format:
#'
#' A two-way factorial ANOVA was conducted to examine the effects of FACTOR1 and FACTOR2 on DV. There was a significant (or non-significant) main effect of FACTOR1; F(DF1, DFERR) = F1, p P1. There was a significant (or non-significant) main effect of FACTOR2; F(DF2, DFERR) = F2, p P2. The interaction between FACTOR1 and FACTOR2 was significant (or non-significant); F(DF3, DFERR) = F3, p P3.
#'
#'
#' @param data A data frame.
#' @param var Name of the numeric column, as a string.
#' @param factor1 Name of the first factor column, as a string.
#' @param factor2 Name of the second factor column, as a string.
#' @param dv Name of the variable to use in the sentence. Defaults to `var`.
#'
#' @returns The write-up as text.
#' @export
#'
#' @examples
#' apa_factorial(mtcars, "mpg", "cyl", "am")
apa_factorial <- function(data, var, factor1, factor2, dv = var) {
  tab <- test_factorial(data, var, factor1, factor2)

  inter <- paste0(factor1, ":", factor2)

  template <- "A two-way factorial ANOVA was conducted to examine the effects of {factor1} and {factor2} on {dv}. There was a {non1}significant main effect of {factor1}; F({df1}, {df_err}) = {f1}, p {p1}. There was a {non2}significant main effect of {factor2}; F({df2}, {df_err}) = {f2}, p {p2}. The interaction between {factor1} and {factor2} was {non3}significant; F({df3}, {df_err}) = {f3}, p {p3}."

  glue::glue(
    template,
    non1   = ifelse(tab[factor1, "Pr(>F)"] < .05, "", "non-"),
    non2   = ifelse(tab[factor2, "Pr(>F)"] < .05, "", "non-"),
    non3   = ifelse(tab[inter, "Pr(>F)"] < .05, "", "non-"),
    df1    = round0(tab[factor1, "Df"], 0),
    df2    = round0(tab[factor2, "Df"], 0),
    df3    = round0(tab[inter, "Df"], 0),
    df_err = round0(tab["Residuals", "Df"], 0),
    f1     = round0(tab[factor1, "F value"], 2),
    f2     = round0(tab[factor2, "F value"], 2),
    f3     = round0(tab[inter, "F value"], 2),
    p1     = format_p(tab[factor1, "Pr(>F)"]),
    p2     = format_p(tab[factor2, "Pr(>F)"]),
    p3     = format_p(tab[inter, "Pr(>F)"])
  )
}

#' APA write-up for a chi-squared test
#'
#' @description
#' With one variable, writes up a goodness-of-fit test with the following format:
#'
#' A chi-squared goodness-of-fit test was conducted on VAR1. There was a significant (or non-significant) difference between the observed and expected frequencies; chi-squared(DF, N = N) = CHI, p PVALUE.
#'
#' With two variables, writes up a test of independence with the following format:
#'
#' A chi-squared test of independence was conducted to examine the relationship between VAR1 and VAR2. There was a significant (or non-significant) association; chi_squared(DF, N = N) = CHI, p PVALUE.
#'
#'
#' @param data The data frame.
#' @param var1 name of the first categorical column, as a string.
#' @param var2 Optional name of a second categorical column, as a string.
#'
#' @returns The write-up as text.
#' @export
#'
#' @examples
#' df <- data.frame(
#'   group = c(rep("A", 30), rep("B", 30)),
#'   answer = c(rep("Yes", 20), rep("No", 10), rep("Yes", 10), rep("No", 20))
#' )
#' apa_chisq(df, "answer")
#' apa_chisq(df, "group", "answer")
apa_chisq <- function(data, var1, var2 = NULL) {
  if (is.null(var2)) {
    res <- chisq.test(table(data[[var1]]))
    template <- "A chi-squared goodness-of-fit test was conducted on {var1}. There was a {non}significant difference between the observed and expected frequencies; \u03c7\u00b2({df}, N = {n}) = {chi}, p {p_value}."
  } else {
    res <- chisq.test(table(data[[var1]], data[[var2]]))
    template <- "A chi-squared test of independence was conducted to examine the relationship between {var1} and {var2}. There was a {non}significant association; \u03c7\u00b2({df}, N = {n}) = {chi}, p {p_value}."
  }

  glue::glue(
    template,
    non     = ifelse(res$p.value < .05, "", "non-"),
    df      = round0(res$parameter, 0),
    n       = sum(res$observed),
    chi     = round0(res$statistic, 2),
    p_value = format_p(res$p.value)
  )
}

#' APA write-up for a robust linear regression
#'
#' @description
#' Fits a robust linear regression (see [test_robust()]) and writes one sentence per predictor in APA style in the following format:
#'
#' A robust linear regression was conducted to predict DV from PREDS.
#'
#'
#' @param data The data frame.
#' @param outcome Name of the outcome column, as a string.
#' @param predictors Names of the predictor columns, as a character vector.
#' @param dv A readable name for the outcome, used in the sentence. Defaults to `outcome`.
#'
#' @returns The write-up as text.
#' @export
#'
#' @examples
#' apa_robust(mtcars, "mpg", c("wt", "hp"))
apa_robust <- function(data, outcome, predictors, dv = outcome) {
  f <- as.formula(paste(outcome, "~", paste(predictors, collapse = " + ")))
  fit <- robustbase::lmrob(f, data = data)
  s <- summary(fit)$coefficients
  s <- s[rownames(s) != "(Intercept)", , drop = FALSE]

  preds <- paste(predictors, collapse = ", ")
  intro <- glue::glue("A robust linear regression was conducted to predict {dv} from {preds}.")

  parts <- glue::glue(
    "{term} was a {non}significant predictor (b = {b}, SE = {se}, t({df}) = {t_value}, p {p_value}).",
    term    = rownames(s),
    non     = ifelse(s[, "Pr(>|t|)"] < .05, "", "non-"),
    b       = round0(s[, "Estimate"], 2),
    se      = round0(s[, "Std. Error"], 2),
    df      = round0(fit$df.residual, 0),
    t_value = round0(s[, "t value"], 2),
    p_value = format_p(s[, "Pr(>|t|)"])
  )

  glue::glue_collapse(c(intro, parts), sep = " ")
}

#' APA write-up for post hoc comparisons
#'
#' @description
#' Compares every pair of groups after an ANOVA and writes the results in APA style in the following format:
#'
#' Post hoc comparisons (LABEL) were conducted on DV.
#'
#'
#' @param data The data frame.
#' @param var Name of the numeric column, as a string.
#' @param group Name of the column with the groups, as a string.
#' @param method `"tukey"` (the default), or an adjustment method such as `"bonferroni"`, or `"holm"`.
#' @param dv Name of the variable to use in the sentence, Defaults to `var`.
#'
#' @returns The write-up as text.
#' @export
#'
#' @examples
#' apa_posthoc(iris, "Sepal.Length", "Species")
apa_posthoc <- function(data, var, group, method = "tukey", dv = var) {
  res <- test_posthoc(data, var, group, method)

  if (method == "tukey") {
    tab <- res[[1]]
    pairs <- rownames(tab)
    p <- tab[, "p adj"]
    label <- "Tukey HSD"
  } else {
    pm <- res$p.value
    idx <- which(!is.na(pm), arr.ind = TRUE)
    pairs <- paste(rownames(pm)[idx[, 1]], colnames(pm)[idx[, 2]], sep = "-")
    p <- pm[idx]
    label <- paste0("pairwise t-tests with ", method, " adjustment")
  }

  intro <- glue::glue("Post hoc comparisons ({label}) were conducted on {dv}.")

  parts <- glue::glue(
    "The {pairs} comparison was {non}significant (p {p_value}).",
    non     = ifelse(p < .05, "", "non-"),
    p_value = format_p(p)
  )

  glue::glue_collapse(c(intro, parts), sep = " ")
}
