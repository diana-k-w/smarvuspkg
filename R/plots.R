#' Histogram
#'
#' Draws and histogram showing how to values of a numeric variable are spread out.
#'
#' @param data A data frame.
#' @param var Name of the numeric column to plot, as a string.
#' @param bins Number of bars. Default is 30.
#'
#' @returns A ggplot object.
#' @export
#'
#' @examples
#' plot_histogram(iris, "Sepal.Length", bins = 15)
plot_histogram <- function(data, var, bins = 30) {
  ggplot2::ggplot(data, ggplot2::aes(x = .data[[var]])) +
    ggplot2::geom_histogram(na.rm = TRUE) +
    ggplot2::labs(x = var, y = "Count")
}

#' Boxplot
#'
#' Draws a boxplot of a numeric variable for each group.
#'
#' @param data A data frame.
#' @param var Name of the numeric column to plot, as a string.
#' @param group Name of the column that defines the groups, as a string.
#'
#' @returns A ggplot object.
#' @export
#'
#' @examples
#' plot_boxplot(iris, "Sepal.Length", "Species")
plot_boxplot <- function(data, var, group) {
  ggplot2::ggplot(data, ggplot2::aes(x = factor(.data[[group]]),
                  y = .data[[var]])) +
    ggplot2::geom_boxplot(na.rm = TRUE) +
    ggplot2::labs(x = group, y = var)
}

#' Violin plot
#'
#' Draws a violin plot of a numeric variable for each group. The width of each shape shows how common each value is.
#'
#' @param data A data frame.
#' @param var Name of the numeric column to plot, as a string.
#' @param group Name of the column tha defines the groups, as a string.
#'
#' @returns A ggplot object.
#' @export
#'
#' @examples
#' plot_violin(iris, "Sepal.Length", "Species")
plot_violin <- function(data, var, group) {
  ggplot2::ggplot(data, ggplot2::aes(x = factor(.data[[group]]),
                                     y = .data[[var]])) +
    ggplot2::geom_violin(na.rm = TRUE) +
    ggplot2::geom_boxplot(width = 0.1, na.rm = TRUE) +
    ggplot2::labs(x = group, y = var)
}

#' Scatterplot
#'
#' Draws a scatterplot of tw numeric variables, with an optional straight line showing the overall trend.
#'
#' @param data A data frame.
#' @param x Name of the column for the horizontal axis, as a string.
#' @param y Name of the column for the vertical axis, as a string.
#' @param line  If `TRUE`, add a straight line of best fit. Default is `TRUE`.
#'
#' @returns A ggplot object that can be customized with ggplot2 layers.
#' @export
#'
#' @examples
#' plot_scatter(iris, "Sepal.Length", "Petal.Length")
#' plot_scatter(iris, "Sepal.Length", "Petal.Length", line = FALSE)
plot_scatter <- function(data, x, y, line = TRUE) {
  p <- ggplot2::ggplot(data, ggplot2::aes(x = .data[[x]], y = .data[[y]])) +
    ggplot2::geom_point(na.rm = TRUE) +
    ggplot2::labs(x = x, y = y)

  if (line) {
    p <- p + ggplot2::geom_smooth(method = "lm", formula = y ~ x, na.rm = TRUE)
  }
  p
}

#' Bar chart for a Likert item
#'
#' Draws how many respondents choose each answer on a Likert item, optionally split by group. Respondents with a missing answer or group are left out.
#'
#' @param data A data frame.
#' @param item Name of the Likert item column, as a string.
#' @param group Optional name of a column to split the bars by.
#' @param percent If `TRUE`, show percentages instead of counts. Default is `FALSE`.
#'
#' @returns A ggplot object.
#' @export
#'
#' @examples
#' df <- data.frame(item = c(1, 2, 3, 4, 5, 3, 4, 2),
#' group = rep(c("A", "B"), 4))
#' plot_likert(df, "item")
#' plot_likert(df, "item", group = "group", percent = TRUE)
plot_likert <- function(data, item, group = NULL, percent = FALSE) {
  if (!item %in% names(data)) {
    stop("Column '", item, "' not found in data.")
  }
  if (!is.null(group) && !group %in% names(data)) {
    stop("Column '", group, "' not found in data.")
  }

  data <- data[!is.na(data[[item]]), ]
  if (!is.null(group)) {
    data <- data[!is.na(data[[group]]), ]
  }

  if (is.null(group)) {
    mapping <- ggplot2::aes(x = factor(.data[[item]]), group = 1)
  } else {
    mapping <- ggplot2::aes(x = factor(.data[[item]]),
                            fill = factor(.data[[group]]),
                            group = factor(.data[[group]]))
  }

  height <- if (percent) {
    ggplot2::aes(y = ggplot2::after_stat(prop))
  } else {
    ggplot2::aes(y = ggplot2::after_stat(count))
  }

  ggplot2::ggplot(data, mapping) +
    ggplot2::geom_bar(mapping = height, position = "dodge") +
    ggplot2::labs(x = item,
                  y = if (percent) "Proportion of respondents" else "Count",
                  fill = group)
}

#' Plot group means
#'
#' Draws the mean of a variable for each group, with error bars showing the mean plus or minus 1.96 standard errors (an approximate 95% interval).
#'
#' @param data A data frame.
#' @param var Name of the numeric column, as a string.
#' @param group Name of the column that defines the groups, as a string.
#'
#' @returns A ggplot object.
#' @export
#'
#' @examples
#' plot_means(iris, "Sepal.Length", "Species")
plot_means <- function(data, var, group) {
  if (!is.numeric(data[[var]])) {
    stop("var` must be a numeric column.")
  }

  data <- data[!is.na(data[[group]]) & !is.na(data[[var]]), ]

  pieces <- split(data[[var]], data[[group]])
  stats <- data.frame(
    level = names(pieces),
    mean = sapply(pieces, mean),
    se = sapply(pieces, function(x) sd(x) / sqrt(length(x))),
    row.names = NULL
  )

  ggplot2::ggplot(stats, ggplot2::aes(x = level, y = mean,
                                      ymin = mean - 1.96 * se,
                                      ymax = mean + 1.96 * se)) +
    ggplot2::geom_pointrange(na.rm = TRUE) +
    ggplot2::labs(x = group, y = paste("Mean of", var))
}

#' Bar chart of counts
#'
#' Draws how many respondents gave each answer to a categorical variable.
#'
#' @param data A data frame.
#' @param var Name of the column to count, as a string.
#' @param top Optional. If given, show only the most common`top` answers.
#'
#' @returns A ggplot object.
#' @export
#'
#' @examples
#' plot_counts(iris, "Species")
plot_counts <- function(data, var, top = NULL) {
  if (!var %in% names(data)) {
    stop("Column '", var, "' not found in data.")
  }

  x <- data[[var]]
  x <- x[!is.na(x) & x != ""]

  counts <- sort(table(x), decreasing = TRUE)
  if (!is.null(top)) {
    counts <- head(counts, top)
  }

  plot_data <- data.frame(
    level = factor(names(counts), levels = names(counts)),
    n = as.integer(counts)
  )

  ggplot2::ggplot(plot_data, ggplot2::aes(x = level, y = n)) +
    ggplot2::geom_col() +
    ggplot2::labs(x = var, y = "Count")
}

#' Interaction plot
#'
#' Draws the mean of a variable for each combination of two factors, with one line per level of the second factor. Lines that are not parallel suggest an interaction. Missing values are left out.
#'
#' @param data A data frame.
#' @param var Name of the numeric column, as a string.
#' @param factor1 Name of the column shown along the horizontal axis.
#' @param factor2 Name of the column shown as separate lines.
#'
#' @returns A ggplot object.
#' @export
#'
#' @examples
#' df <- data.frame(score = c(3, 4, 5, 2, 3, 4, 5, 4),
#' group = rep(c("A", "B"), 4),
#' time = rep(c("Pre", "Post"), each = 4))
#' plot_interaction(df, "score", "time", "group")
plot_interaction <- function(data, var, factor1, factor2) {
  data <- data[!is.na(data[[factor1]]) & !is.na(data[[factor2]]), ]

  ggplot2::ggplot(data, ggplot2::aes(x = factor(.data[[factor1]]),
                                     y = .data[[var]],
                                     colour = factor(.data[[factor2]]),
                                     group = factor(.data[[factor2]]))) +
    ggplot2::stat_summary(fun = mean, geom = "point", na.rm = TRUE) +
    ggplot2::stat_summary(fun = mean, geom ="line", na.rm = TRUE) +
    ggplot2::labs(x = factor1, y = paste("Mean of", var), colour = factor2)
}

#' Clean theme for smarvuspkg plots
#'
#' A simple, minimal ggplot2 theme used by the plot functions in this package. You can also add it to your own ggplot2 plots to give them the same look.
#'
#' @param base_size Base text size for the plot. Default is 12.
#'
#' @returns A ggplot2 theme object. to be added to a plot with `+`.
#' @export
#'
#' @examples
#' ggplot2::ggplot(mtcars, ggplot2::aes(x = wt, y = mpg)) +
#'   ggplot2::geom_point() +
#'   theme_smarvus()
theme_smarvus <- function(base_size = 12) {
  ggplot2::theme_minimal(base_size = base_size) +
    ggplot2::theme(
      panel.grid.minor = ggplot2::element_blank(),
      plot.title = ggplot2::element_text(face = "bold"),
      legend.position = "bottom"
    )
}

#' APA-style theme for plots
#'
#' A plain black and white ggplot2 theme that follows APA figure guidelines: no gridlines, black axis lines, and a sans-serif font. Titles are left out because APA puts the figure number and title above the figure, in the caption of your document. Add it to your own ggplot2 plots with `+`.
#'
#' @param base_size Base text size for the plot. Default is 12.
#'
#' @returns A ggplot2 theme object
#' @export
#'
#' @examples
#' ggplot2::ggplot(mtcars, ggplot2::aes(x = wt, y = mpg)) +
#'   ggplot2::geom_point() +
#'   theme_apa()
theme_apa <- function(base_size = 12) {
  ggplot2::theme_classic(base_size = base_size, base_family = "sans") +
    ggplot2::theme(
      axis.line = ggplot2::element_line(colour = "black"),
      axis.text = ggplot2::element_text(colour = "black"),
      panel.grid = ggplot2::element_blank(),
      legend.position = "right"
    )
}
