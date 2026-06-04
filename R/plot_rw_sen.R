#' Plot Rolling Window Sen's Slope
#'
#' @param results Output from rw_mk().
#' @param title Plot title.
#'
#' @return A ggplot object.
#'
#' @export
plot_rw_sen <- function(results,
                        title = "Rolling Window Sen's Slope") {

  ggplot2::ggplot(results, ggplot2::aes(x = start_year, y = sen_slope)) +
    ggplot2::geom_line() +
    ggplot2::geom_point() +
    ggplot2::geom_hline(yintercept = 0, linetype = "dashed") +
    ggplot2::labs(
      title = title,
      x = "Start year of rolling window",
      y = "Sen's slope"
    ) +
    ggplot2::theme_bw()
}
