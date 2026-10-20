#' Keep only valid respondents
#'
#' Removes respondents who did not finish the survey, were marked ineligible, or failed the attention checks. A message reports how many respondents were kept.
#'
#' @param data A data frame.
#' @param complete If `TRUE`, keep only respondents with progress of 100.
#' @param eligibility If `TRUE`, remove respondents answering "No" in the eligibility columns. Blanks are kept.
#' @param attention If `TRUE`, remove respondents who failed the attention checks (see [check_attention()]).
#' @param crt If `TRUE`, also remove respondents who said they looked up the answers online (`crt_check2`). Default is `FALSE`.
#' @param eligibility_cols Names of the eligibility columns.
#'
#' @returns The data frame with only the valid respondents.
#' @export
#'
#' @examples
#' df <- data.frame(
#' progress = c(100, 50, 100),
#' eligibility_ug = c("Yes", "Yes", "No"),
#' eligibility_stats = c("Yes", "Yes", "Yes")
#' )
#' filter_valid(df, attention = FALSE)
filter_valid <- function(data,
                         complete = TRUE,
                         eligibility = TRUE,
                         attention = TRUE,
                         crt = FALSE,
                         eligibility_cols = c("eligibility_ug",
                                            "eligibility_stats")) {
  keep <- rep(TRUE, nrow(data))

  if (complete) {
    progress <- suppressWarnings(as.numeric(data$progress))
    keep <- keep & !is.na(progress) & progress == 100
  }

  if (eligibility) {
    for (col in eligibility_cols) {
      keep <- keep & (is.na(data[[col]]) | data[[col]] != "No")
    }
  }

  if (attention) {
    keep <- keep & check_attention(data)
  }

  if (crt) {
    if (!"crt_check2" %in% names(data)) {
      stop("The column crt_check2 is not in the data.")
    }
    keep <- keep & (is.na(data$crt_check2) | data$crt_check2 != "Yes")
  }

  message("Kept ", sum(keep), " of ", nrow(data), " respondents.")
  data[keep, ]
}
