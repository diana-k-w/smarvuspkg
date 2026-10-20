#' Check attention-check items
#'
#' Checks whether each respondent gave the expected answer on the survey's attention-check items. Blank answers are not counted as failures.
#'
#' @param data A data frame.
#' @param checks A named numeric vector. The names are the attention-check columns and the values are the correct answers. The default is the six attebtion-check items in the SMARVUS survey.
#'
#' @returns A logistical vector with one value per respondent: `TRUE` if they passed every check, `FALSE` otherwise.
#' @export
#'
#' @examples
#' df <- data.frame(q1 = c(1, 2, 1), q2 = c(5, 5, 4))
#' check_attention(df, checks = c(q1 = 1, q2 = 5))
check_attention <- function(data,
                            checks = c(Q7.1_24 = 1,
                                       Q8.1_21 = 5,
                                       Q9.1_22 = 1,
                                       Q11.1_9 = 3,
                                       Q13.1_17 = 2,
                                       Q15.1_9 = 4)) {

  not_found <- setdiff(names(checks), names(data))
  if (length(not_found) > 0) {
    stop("These attention-check columns are not in the data: ",
         paste(not_found, collapse = ", "))
  }

  failed <- do.call(cbind, lapply(names(checks), function(col) {
    answer <- suppressWarnings(as.numeric(data[[col]]))
    !is.na(answer) & answer != checks [[col]]
  }))

  rowSums(failed) == 0
}
