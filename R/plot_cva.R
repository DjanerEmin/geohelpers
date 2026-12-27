#' Polar plot of change vectors
#'
#' @param x raster from [r_cva()], or a data frame with the columns `angle` and
#'   `magnitude`
#' @param colour optional name of a column with classes, shown by colour and (up
#'   to six classes) shape
#'
#' @return A ggplot object. Add `ggplot2::facet_wrap()` to compare periods.
#' @export
#'
#' @examplesIf requireNamespace("ggplot2", quietly = TRUE)
#' x <- data.frame(angle = c(10, 100, 200), magnitude = 1:3, change = c("a", "a", "b"))
#' plot_cva(x, colour = "change")
plot_cva <- function(x, colour = NULL) {
  need_package("ggplot2", "plot_cva()")
  if (inherits(x, "SpatRaster")) {
    x <- terra::as.data.frame(x)
  }
  stopifnot(all(c("angle", "magnitude", colour) %in% names(x)))
  if (!is.null(colour)) {
    x[[colour]] <- as.factor(x[[colour]])
  }
  .data <- ggplot2::.data

  p <- ggplot2::ggplot(x, ggplot2::aes(.data$angle, .data$magnitude)) +
    ggplot2::scale_x_continuous(
      limits = c(0, 360),
      breaks = c(0, 90, 180, 270)
    ) +
    ggplot2::scale_y_continuous(limits = c(0, NA)) +
    ggplot2::coord_polar() +
    ggplot2::labs(x = "angle (degrees)", y = "magnitude") +
    ggplot2::theme_minimal() +
    ggplot2::theme(
      legend.position = "bottom",
      panel.grid.minor = ggplot2::element_blank()
    )

  if (is.null(colour)) {
    return(p + ggplot2::geom_point(colour = plot_palette[1], alpha = 0.7))
  }

  n <- nlevels(x[[colour]])
  mapping <- ggplot2::aes(colour = .data[[colour]])
  if (n <= 6) {
    mapping <- ggplot2::aes(colour = .data[[colour]], shape = .data[[colour]])
  }
  p <- p +
    ggplot2::geom_point(mapping, alpha = 0.7, size = 2) +
    ggplot2::labs(colour = colour, shape = colour)

  if (n <= length(plot_palette)) {
    p <- p + ggplot2::scale_colour_manual(values = plot_palette)
  }
  p
}


plot_palette <- c(
  "#C95C35", "#0A7575", "#D1A24A", "#4E6E8E", "#6F7D4E", "#7A5C6E", "#8F9089"
)
