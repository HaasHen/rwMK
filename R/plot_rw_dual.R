#' Dual-Axis Plot of RW-MK Z Scores and Sen's Slope
#'
#' Creates a base R dual-axis plot showing Mann-Kendall Z scores and
#' Sen's slope across rolling windows.
#'
#' @param results Output from rw_mk().
#' @param whole_z Optional whole-period MK Z statistic.
#' @param title Plot title.
#' @param file Optional file path. If provided, saves plot as PNG.
#' @param width Plot width in pixels. Default is 3000.
#' @param height Plot height in pixels. Default is 2400.
#' @param res Resolution in dpi. Default is 300.
#'
#' @return Invisibly returns results.
#'
#' @export
plot_rw_dual <- function(results,
                         whole_z = NULL,
                         title = "Rolling Window Mann-Kendall and Sen's Slope",
                         file = NULL,
                         width = 3000,
                         height = 2400,
                         res = 300) {

  if (!is.data.frame(results)) {
    stop("results must be a data frame returned by rw_mk().")
  }

  if (!is.null(file)) {
    grDevices::png(file, width = width, height = height, res = res)
    on.exit(grDevices::dev.off())
  }

  x <- seq_len(nrow(results))
  x_labels <- results$years

  buffer <- 0.5
  y_min <- min(results$mk_z, na.rm = TRUE) - buffer
  y_max <- max(results$mk_z, na.rm = TRUE) + buffer

  graphics::par(mar = c(8, 5, 5, 5) + 0.1)

  graphics::plot(
    x, results$mk_z,
    xaxt = "n",
    xlab = "Years",
    ylab = "Mann-Kendall Z score",
    type = "b",
    pch = 21,
    bg = "red",
    col = "blue",
    lwd = 2,
    ylim = c(y_min, y_max)
  )

  graphics::axis(
    1,
    at = x,
    labels = x_labels,
    las = 2,
    cex.axis = 0.8
  )

  graphics::abline(h = c(1.96, -1.96), col = "red", lwd = 2, lty = 2)
  graphics::abline(h = c(1.645, -1.645), col = "red", lwd = 2, lty = 3)

  if (!is.null(whole_z)) {
    graphics::abline(h = whole_z, col = "black", lwd = 2, lty = 2)
  }

  graphics::par(new = TRUE)

  graphics::plot(
    x, results$sen_slope,
    xaxt = "n",
    yaxt = "n",
    xlab = "",
    ylab = "",
    type = "b",
    pch = 21,
    bg = "yellow",
    col = "brown",
    lwd = 2
  )

  graphics::axis(side = 4, at = pretty(range(results$sen_slope, na.rm = TRUE)))
  graphics::mtext("Sen's slope", side = 4, line = 3)

  graphics::title(title)

  invisible(results)
}
