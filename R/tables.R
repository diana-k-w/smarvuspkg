#' Frequency table
#'
#' Counts how many respondents gave each answer to a variable, and what percentage of the answers that is.
#'
#' @param data A data frame.
#' @param var Name of the column to count, as a string.
#'
#' @returns A data frame with one row per answer" `level`, `n`, and `percent`.
#' @export
#'
#' @examples
#' df <- data.frame(answer = c("Yes", "No", "Yes", "Yes"))
#' freq_table(df, "answer")
freq_table <- function(data, var) {
  counts <- table(data[[var]])
  data.frame(
    level = names(counts),
    n = as.integer(counts),
    percent = round(100* as.integer(counts) / sum(counts), 1)
  )
}

#' Make a nicely formatted table
#'
#' Formats a data frame as a clean table using [knitr::kable()].
#'
#' @param x A data frame, such as the output of [freq_table()].
#' @param caption Optional title shown above the table.
#' @param digits Number of decimal places for numbers. Default is 2.
#'
#' @returns A formatted table.
#' @export
#'
#' @examples
#' df <- data.frame(answer = c("Yes", "No", "Yes", "Yes"))
#' make_table(freq_table(df, "answer"), caption = "Answers")
make_table <- function(x, caption = NULL, digits = 2) {
  knitr::kable(x, caption = caption, digits = digits)
}
