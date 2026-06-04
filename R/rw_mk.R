#' Rolling Window Mann-Kendall Test
#'
#' Applies the Mann-Kendall test and Sen's slope estimator to overlapping
#' rolling windows of a hydrological or environmental time series.
#'
#' @param data A data frame containing year and value columns.
#' @param year_col Name of the year column as a string.
#' @param value_col Name of the variable column as a string.
#' @param window Window length in years. Default is 30.
#' @param step Step size between rolling windows. Default is 1.
#' @param alpha Significance level used to classify trends. Default is 0.05.
#'
#' @return A data frame containing the start year, end year, window label,
#' Mann-Kendall Z statistic, p-value, Sen's slope, and trend classification.
#'
#' @examples
#' data <- data.frame(
#'   Year = 1980:2020,
#'   Flow = rnorm(41, mean = 500, sd = 100)
#' )
#'
#' results <- rw_mk(data, year_col = "Year", value_col = "Flow", window = 20)
#' head(results)
#'
#' @export
rw_mk <- function(data, year_col, value_col, window = 30, step = 1, alpha = 0.05) {

  if (!is.data.frame(data)) {
    stop("data must be a data frame.")
  }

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

  if (window < 2) {
    stop("window must be at least 2.")
  }

  if (step < 1) {
    stop("step must be at least 1.")
  }

  if (window > length(unique(years))) {
    stop("window is longer than the available time series.")
  }

  start_years <- seq(
    from = min(years, na.rm = TRUE),
    to = max(years, na.rm = TRUE) - window + 1,
    by = step
  )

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

    data.frame(
      start_year = start_year,
      end_year = end_year,
      years = paste0(start_year, "-", end_year),
      mk_z = mk_z,
      p_value = p_value,
      sen_slope = sen_slope,
      trend = classify_trend(p_value, sen_slope, alpha)
    )
  })

  results <- do.call(rbind, results)

  attr(results, "window") <- window
  attr(results, "step") <- step
  attr(results, "alpha") <- alpha
  attr(results, "value_col") <- value_col

  results
}
