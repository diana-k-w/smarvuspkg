#' Count missing values
#'
#' Counts how many values are missing (NA) in each column, and what percentage of rows that is.
#'
#' @param data A data frame.
#'
#' @returns A data frame with one row per column (`column`, `n_missing`, `percent_missing`), sorted from most to least missing.
#' @export
#'
#' @examples
#' df <- data.frame(a = c(1, NA, 3), b = c(NA, NA, 3))
#' count_missing(df)
count_missing <- function(data) {
  counts <- colSums(is.na(data))
  out <- data.frame(
    column = names(counts),
    n_missing = counts,
    percent_missing = round(100 * counts/nrow(data), 1),
    row.names = NULL
  )
  out[order(-out$n_missing), ]
}

#' Find the mode
#'
#' Finds the most common value in a vector. If several values tie, all of them are returned. Missing values are ignored.
#'
#' @param x A vector.
#'
#' @returns The most frequent value(s) in `x`.
#' @export
#'
#' @examples
#' find_mode(c(1, 2, 2, 3))
#' find_mode(c(1, 1, 2, 2))
find_mode <- function(x) {
  x <- x[!is.na(x)]
  values <- unique(x)
  counts <- tabulate(match(x, values))
  values[counts == max(counts)]
}

#' Format a p-value in APA style
#'
#' Turns a p-value into APA-style text: values below .001 become "< .001", and all others are shown to three decimals without a leading zero (e.g. "= .043").
#'
#' @param p A p-value (a number, or a vector of numbers).
#'
#' @returns A character string, such as `"< .001"` or `"= .043"`.
format_p<- function(p) {
  ifelse(p < .001, "< .001", paste0("= ", sub("^0", "", sprintf("%.3f", p))))
}


#' Round with Trailing Zeroes
#'
#' @param x a numeric vector.
#' @param digits integer indicating the number of decimal places to be used.
#'
#' @returns character string of formatted number
round0 <- function(x, digits = 0) {
  fmt <- paste0("%.", digits, "f")
  x0 <- sprintf(fmt, x)

  return(x0)
}

#' Find columns by keyword
#'
#' @param data Returns the names of the columns whose name contains a keyword. The search ignores upper and lower case.
#' @param keyword A word or part of a word to look for in the column names.
#'
#' @returns A character vector of matching column names.
#' @export
#'
#' @examples
#' df <- data.frame(stats_anxiety_1 = 1, stats_anxiety_2 = 2, age = 3)
#' find_columns(df, "anxiety")
find_columns <- function(data, keyword) {
  names(data)[grepl(tolower(keyword), tolower(names(data)), fixed = TRUE)]
}

#' Reverse-score survey items
#'
#' Reverses the scoring of chosen items (for example, 1 become 5 on a 1-5 scale). The reversed scores are added as new column ending in `_r` and the original columns are left unchanged.
#'
#' @param data A data frame.
#' @param items Names of the columns to reverse, as a character vector.
#' @param min The lowest possible answer on the scale. Default is 1.
#' @param max The highest possible answer on the scale. Default is 5.
#'
#' @returns The data frame with one new `_r` column per item.
#' @export
#'
#' @examples
#' df <- data.frame(q1 = c(1, 2, 5))
#' reverse_score(df, "q1", min = 1, max = 5)
reverse_score <- function(data, items, min = 1, max = 5) {
  for (item in items) {
    values <- suppressWarnings(as.numeric(data[[item]]))
    new_name <- paste0(item, "_r")
    data[[paste0(item, "_r")]] <- (min + max) - values
    data <- move_after(data, new_name, item)
  }
  data
}

#' Convert columns to numbers
#'
#' Turns the chosen columns into numeric columns. Anything that is not a number (such as "Not Administered") becomes NA.
#'
#' @param data A data frame.
#' @param cols Names of the columns to convert, as a character vector.
#'
#' @returns The data frame with the chosen columns converted to numbers.
#' @export
#'
#' @examples
#' df <- data.frame(q1 = c("1", "2", "Not Administered"))
#' convert_numeric(df, "q1")
convert_numeric <- function(data, cols) {
  for (col in cols) {
    data[[col]] <- suppressWarnings(as.numeric(data[[col]]))
  }
  data
}

#' Add labels to Likert items
#'
#' Adds a labelled version of each chosen item (for example, 1 becomes "Strongly disagree"). The labelled versions are new columns ending in `_label`, and the original columns are left unchanged.
#'
#' @param data A data frame.
#' @param items Names of the items to label, as a character vector.
#' @param labels The label wording in order, from the lowest answer (1) up.
#'
#' @returns The data frame with one new `_label` column per item.
#' @export
#'
#' @examples
#' df <- data.frame(q1 = c(1, 3, 5))
#' agree <- c("Strongly disagree", "Disagree", "Neutral", "Agree", "Strongly agree")
#' label_likert(df, "q1", labels = agree)
label_likert <- function(data, items, labels) {
  for (item in items) {
    values <- suppressWarnings(as.numeric(data[[item]]))
    data[[paste0(item, "_label")]] <- factor(values,
                                             levels = seq_along(labels),
                                             labels = labels)
    data <- move_after(data, paste0(item, "_label"), item)
  }
  data
}

#' Move a column so it sits right after another column
#'
#' @param data A data frame.
#' @param new Name of the column to move.
#' @param after Name of the original column.
#'
#' @returns The data frame with one new `_label` column per item directly after the original column.
move_after <- function(data, new, after) {
  cols <- names(data)
  cols <- cols[cols != new]
  cols <- append(cols, new, after = match(after, cols))
  data[cols]
}

#' Move columns to the front of the data
#'
#'Puts the chosen columns first, in the order you give them, and keeps all other columns in their original order.
#'
#' @param data A data frame.
#' @param cols Names of the columns to move, as a character vector.
#'
#' @returns The data frame with the chosen columns first.
#' @export
#'
#' @examples
#' df <- data.frame(q1 = 1:2, q2 = 3:4, score = 5:6)
#' move_to_front(df, "score")
move_to_front <- function(data, cols){
  if (!all(cols %in% names(data))) {
    stop("Some colums were not found in data.")
  }

  rest <- setdiff(names(data), cols)
  data[c(cols, rest)]
}

#' Calculates the mean of the chosen questions, for each participant
#'
#' @details
#' Missing answers are ignored, so a participant's score is the mean of the questions they answered. A participant who answered none of them gets `NaN`.
#' The item columns are converted to numbers in the returned data.
#'
#'
#' @param data A data frame.
#' @param items character vector of column names.
#' @param name the new column, as a string.
#'
#' @returns The data with the new column added at the end.
#' @export
#'
#' @examples
#' df <- data.frame(q1 = c(5, 1), q2 = c(4, 2), q3 = c(5, 3))
#'
#' # A subscale: the mean of three questions
#' df <- compute_mean(df, c("q1", "q2", "q3"), "trait_anxiety")
#' df
compute_mean <- function(data, items, name) {
  for (item in items) {
    data[[item]] <- suppressWarnings(as.numeric(data[[item]]))
  }
  data[[name]] <- rowMeans(data[items], na.rm = TRUE)
  data
}

#' Rename columns
#'
#' Renames the columns named in a lookup and leaves all other columns as they are.
#'
#' @param data A data frame.
#' @param lookup A named character vector. Each name is an existing column name, and each value is the new name for it.
#'
#' @returns The data frame with the chosen columns renamed. A warning is given for any name in the lookup that is not a column of the data.
#' @export
#'
#' @examples
#' df <- data.frame(q1 = 1:2, q2 = 3:4, q3 = 5:6)
#' rename_columns(df, c(q1 = "anxiety_1", q2 = "anxiety_3"))
rename_columns <- function(data, lookup) {
  unknown <- setdiff(names(lookup), names(data))
  if (length(unknown) > 0) {
    warning("These columns were not found: ", paste(unknown, collapse = ", "))
  }

  pos <- match(names(data), names(lookup))
  has_new <- !is.na(pos)
  names(data)[has_new] <- unname(lookup[pos[has_new]])
  data
}
