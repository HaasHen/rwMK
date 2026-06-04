#' Plot Rolling Window Mann-Kendall Z Scores
#'
#' @param results Output from rw_mk().
#' @param title Plot title.
#' @param show_90 Logical. If TRUE, show 90 percent significance thresholds.
#' @param show_95 Logical. If TRUE, show 95 percent significance thresholds.
#'
#' @return A ggplot object.
#'
#' @export
plot_rw_mk <- function(results,
                       title = "Rolling Window Mann-Kendall Results",
                       show_90 = TRUE,
                       show_95 = TRUE) {

  p <- ggplot2::ggplot(results, ggplot2::aes(x = start_year, y = mk_z)) +
    ggplot2::geom_line() +
    ggplot2::geom_point() +
    ggplot2::labs(
      title = title,
      x = "Start year of rolling window",
      y = "Mann-Kendall Z score"
    ) +
    ggplot2::theme_bw()

  if (show_95) {
    p <- p +
      ggplot2::geom_hline(yintercept = c(-1.96, 1.96), linetype = "dashed")
  }

  if (show_90) {
    p <- p +
      ggplot2::geom_hline(yintercept = c(-1.645, 1.645), linetype = "dotted")
  }

  p
}
