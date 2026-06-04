#' Claiborne River Annual Streamflow Dataset
#'
#' Annual mean streamflow observations used as an example dataset for
#' demonstrating the Rolling Window Mann-Kendall (RW-MK) workflow.
#'
#' The dataset contains 41 years of annual streamflow records and is
#' distributed with the rwMK package for reproducible examples.
#'
#' @format A data frame with 41 rows and 2 variables:
#' \describe{
#'   \item{Year}{Calendar year.}
#'   \item{Flow}{Mean annual streamflow.}
#' }
#'
#' @examples
#' data(claiborne_flow)
#' head(claiborne_flow)
#'
#' @source Example annual streamflow dataset included with rwMK.
"claiborne_flow"
