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

#' Summary of columns
#'
#' Includes the type, amount of data missing, amount of different values, amount of empty text, and amount of `Not Administered` questions.
#'
#' @param data A data frame.
#'
#' @returns A data frame with one row per column.
#' @export
#'
#' @examples
#' df <- data.frame(
#' age = c("18-25", "26-30", NA, "18-25"),
#' score = c(4, NA, 2, 5),
#' q1 = c("5", "3", "Not Administered", "5"),
#' note = c("a", "", "b", "a")
#' )
#' column_summary(df)
column_summary <- function(data) {
  data.frame(
    column = names(data),
    type = sapply(data, function(x) class(x)[1]),
    n_missing = sapply(data, function(x) sum(is.na(x))),
    n_unique = sapply(data, function(x) length(unique(x[!is.na(x)]))),
    n_blank = sapply(data, function(x) sum(x == "", na.rm = TRUE)),
    n_not_administered = sapply(data, function(x) sum(x == "Not Administered", na.rm = TRUE)),
    row.names = NULL
  )
}
