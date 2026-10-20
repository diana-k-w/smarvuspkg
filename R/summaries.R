#' Summarize a numeric variable
#'
#' Calculates the number of answers, mean, median, and standard deviation of a numeric variable. Missing values are ignored.
#'
#' @param x A numeric vector.
#'
#' @returns A named vector with `n`, `mean`, `median`, and `sd`.
#' @export
#'
#' @examples
#' summarize_data(c(1, 2, 3, 4, NA))
summarize_data <- function (x){
  c(n = sum(!is.na(x)),
    mean = mean(x, na.rm = TRUE),
    median = median(x, na.rm = TRUE),
    sd = sd(x, na.rm = TRUE)
  )
}

#' Summarize a variable by group
#'
#' @param data A data frame.
#' @param var Name of the numeric column to summarize, as a string.
#' @param group Name of the column that defines the groups, as a string.
#'
#' @returns A data frame with one row per group and the columns `n`, `mean`, `median`, `sd`.
#' @export
#'
#' @examples
#' df <- data.frame(score = c(1, 2, 3, 4), group = c("a", "a", "b", "b"))
#' summarize_by_group(df, "score", "group")
summarize_by_group <- function(data, var, group) {
  pieces <- split(data[[var]], data [[group]])
  result <- t(sapply(pieces, summarize_data))
  out <- data.frame(names(pieces), result, row.names = NULL)
  names(out)[1] <- group
  out
}
