#' Reclassify by thresholds
#'
#' Cuts the values at one or more thresholds, without having to write the
#' reclassification matrix. `r_reclassify_quantile()` takes the thresholds from
#' the quantiles, so that the classes are of about equal size.
#'
#' @param r raster
#' @param threshold thresholds in increasing order
#' @param becomes the new values, one more than there are thresholds
#' @param right if `TRUE` a value equal to a threshold belongs to the class
#'   below it, otherwise to the class above it
#' @param n number of classes
#' @param ... passed to [terra::writeRaster()]
#'
#' @return Reclassified raster.
#' @order 1
#' @export
#'
#' @examples
#' r <- terra::rast(nrows = 1, ncols = 4, vals = c(1, 5, 6, 20))
#' terra::values(r_reclassify_threshold(r, c(5, 10), becomes = 1:3))
#' terra::values(r_reclassify_quantile(r, n = 2))
r_reclassify_threshold <- function(r, threshold, becomes, right = TRUE, ...) {
  if (length(becomes) != length(threshold) + 1) {
    stop("`becomes` needs one value more than `threshold`.", call. = FALSE)
  }
  if (anyNA(threshold) || is.unsorted(threshold, strictly = TRUE)) {
    stop("`threshold` must be strictly increasing.", call. = FALSE)
  }
  rcl <- cbind(c(-Inf, threshold), c(threshold, Inf), becomes)

  as_rast(r) |>
    terra::classify(unname(rcl), right = right, include.lowest = TRUE) |>
    write_rast(...)
}
