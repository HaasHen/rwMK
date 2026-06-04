#' Whole-Period Mann-Kendall Test
#'
#' Applies the Mann-Kendall test and Sen's slope estimator to the full
#' available time series.
#'
#' @param data A data frame containing year and value columns.
#' @param value_col Name of the variable column as a string.
#'
#' @return A one-row data frame with full-period MK Z statistic, p-value,
#' Sen's slope, and mean value.
#'
#' @examples
#' data <- data.frame(Year = 1980:2020, Flow = rnorm(41))
#' whole_mk(data, value_col = "Flow")
#'
#' @export
whole_mk <- function(data, value_col) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

  if (!value_col %in% names(data)) {
    stop("value_col not found in data.")
  }

  values <- data[[value_col]]

  if (!is.numeric(values)) {
    stop("value_col must be numeric.")
  }

  values <- values[!is.na(values)]

  if (length(values) < 2) {
    stop("At least two non-missing values are required.")
  }

  mk_result <- trend::mk.test(values)
  sen_result <- trend::sens.slope(values)

  data.frame(
    mk_z = as.numeric(mk_result$statistic),
    p_value = as.numeric(mk_result$p.value),
    sen_slope = as.numeric(sen_result$estimate),
    mean_value = mean(values, na.rm = TRUE)
  )
}
