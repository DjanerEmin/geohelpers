#' Change vector analysis
#'
#' Describes the change between two dates in the space of two bands (for example
#' red and near infrared) by its direction and its size.
#'
#' The angle is in degrees from 0 to 360, clockwise from an increase in the
#' second band: 0 is an increase in band 2 only, 90 an increase in band 1 only,
#' 180 a decrease in band 2 only and 270 a decrease in band 1 only. A cell
#' without any change has the magnitude 0 and the angle 0.
#'
#' @param t1,t2 rasters of the first and the second date, each with the same two
#'   bands
#' @param threshold cells with a smaller magnitude are set to `NA`
#' @param tmf alternative to `threshold`: a factor which is multiplied with the
#'   median of all magnitudes above 0
#' @param ... passed to [terra::writeRaster()]
#'
#' @return Raster with the layers `angle` and `magnitude`.
#' @seealso [plot_cva()], [otsu()]
#' @export
#'
#' @examples
#' t1 <- terra::rast(nrows = 1, ncols = 2, nlyrs = 2, vals = c(1, 1, 1, 1))
#' t2 <- terra::rast(nrows = 1, ncols = 2, nlyrs = 2, vals = c(4, 1, 5, 0))
#' terra::values(r_cva(t1, t2))
r_cva <- function(t1, t2, threshold = NULL, tmf = NULL, ...) {
  if (!is.null(threshold) && !is.null(tmf)) {
    stop("Use either `threshold` or `tmf`.", call. = FALSE)
  }
  t1 <- as_rast(t1)
  t2 <- as_rast(t2)
  check_layers(t1, 2)
  check_layers(t2, 2)

  dif <- t2 - t1
  magnitude <- sqrt(dif[[1]]^2 + dif[[2]]^2)
  angle <- terra::atan_2(dif[[1]], dif[[2]]) * 180 / pi
  angle <- terra::ifel(angle < 0, angle + 360, angle)

  out <- c(angle, magnitude)
  names(out) <- c("angle", "magnitude")

  if (!is.null(tmf)) {
    v <- terra::values(magnitude)
    threshold <- tmf * stats::median(v[which(v > 0)])
  }
  if (!is.null(threshold)) {
    out <- terra::ifel(magnitude < threshold, NA, out)
    names(out) <- c("angle", "magnitude")
  }
  write_rast(out, ...)
}
