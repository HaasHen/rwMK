#' Export RW-MK Results
#'
#' Exports RW-MK results to a CSV file.
#'
#' @param results Output from rw_mk().
#' @param file Output CSV file path.
#'
#' @return Invisibly returns the exported results.
#'
#' @examples
#' data <- data.frame(Year = 1980:2020, Flow = rnorm(41))
#' results <- rw_mk(data, "Year", "Flow", window = 20)
#' export_rw_mk(results, tempfile(fileext = ".csv"))
#'
#' @export
export_rw_mk <- function(results, file = "rw_mk_results.csv") {

  if (!is.data.frame(results)) {
    stop("results must be a data frame returned by rw_mk().")
  }

  utils::write.csv(results, file, row.names = FALSE)

  invisible(results)
}
