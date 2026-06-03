#' Rolling Window Mann-Kendall Test
#'
#' Applies the Mann-Kendall test and Sen's slope estimator to overlapping
#' rolling windows of a time series.
#'
#' @param data A data frame containing year and value columns.
#' @param year_col Name of the year column as a string.
#' @param value_col Name of the variable column as a string.
#' @param window Window length in years. Default is 30.
#' @param step Step size between rolling windows. Default is 1.
#' @param alpha Significance level. Default is 0.05.
#'
#' @return A data frame with start year, end year, MK Z statistic, p-value,
#' Sen's slope, and trend classification.
#'
#' @export
rw_mk <- function(data, year_col, value_col, window = 30, step = 1, alpha = 0.05) {

  if (!year_col %in% names(data)) {
    stop("year_col not found in data.")
  }

  if (!value_col %in% names(data)) {
    stop("value_col not found in data.")
  }

  years <- data[[year_col]]
  values <- data[[value_col]]

  if (!is.numeric(years)) {
    stop("year_col must be numeric.")
  }

  if (!is.numeric(values)) {
    stop("value_col must be numeric.")
  }

  start_years <- seq(min(years, na.rm = TRUE),
                     max(years, na.rm = TRUE) - window + 1,
                     by = step)

  results <- lapply(start_years, function(start_year) {

    end_year <- start_year + window - 1

    window_data <- values[years >= start_year & years <= end_year]
    window_data <- window_data[!is.na(window_data)]

    if (length(window_data) < 2) {
      return(data.frame(
        start_year = start_year,
        end_year = end_year,
        years = paste0(start_year, "-", end_year),
        mk_z = NA_real_,
        p_value = NA_real_,
        sen_slope = NA_real_,
        trend = NA_character_
      ))
    }

    mk_result <- trend::mk.test(window_data)
    sen_result <- trend::sens.slope(window_data)

    mk_z <- as.numeric(mk_result$statistic)
    p_value <- as.numeric(mk_result$p.value)
    sen_slope <- as.numeric(sen_result$estimate)

    trend_class <- ifelse(
      is.na(p_value),
      NA_character_,
      ifelse(
        p_value <= alpha & sen_slope > 0, "Increasing",
        ifelse(p_value <= alpha & sen_slope < 0, "Decreasing", "No trend")
      )
    )

    data.frame(
      start_year = start_year,
      end_year = end_year,
      years = paste0(start_year, "-", end_year),
      mk_z = mk_z,
      p_value = p_value,
      sen_slope = sen_slope,
      trend = trend_class
    )
  })

  do.call(rbind, results)
}
usethis::use_git()
usethis::use_github()
devtools::install_github("HaasHen/rwMK")
