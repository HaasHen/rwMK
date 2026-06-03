#' Plot Rolling Window Mann-Kendall Results
#'
#' @param results Output from rw_mk().
#' @param title Plot title.
#'
#' @return A ggplot object.
#'
#' @export
plot_rw_mk <- function(results, title = "Rolling Window Mann-Kendall Results") {

  ggplot2::ggplot(results, ggplot2::aes(x = start_year, y = mk_z)) +
    ggplot2::geom_line() +
    ggplot2::geom_point() +
    ggplot2::geom_hline(yintercept = c(-1.96, 1.96), linetype = "dashed") +
    ggplot2::geom_hline(yintercept = c(-1.645, 1.645), linetype = "dotted") +
    ggplot2::labs(
      title = title,
      x = "Start year of rolling window",
      y = "Mann-Kendall Z score"
    ) +
    ggplot2::theme_bw()
}
