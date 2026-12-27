#' Turn a continuous raster into a mask
#'
#' @param r raster, for example a forest cover in percent
#' @param threshold threshold value
#' @param above keep the values above the threshold? By default those below
#'   (and equal to) it are kept.
#' @param value value for the kept cells
#' @param other value for all other cells
#' @inheritParams r_reclassify_threshold
#'
#' @return Raster with `value` and `other`. Cells without data stay `NA`.
#' @export
#'
#' @examples
#' r <- terra::rast(nrows = 1, ncols = 4, vals = c(10, 45, 60, NA))
#' terra::values(r_harden(r, 45, above = TRUE))
#' terra::values(r_harden(r, 45, above = TRUE, other = 0))
r_harden <- function(r, threshold, above = FALSE, value = 1, other = NA,
                     right = TRUE, ...) {
  stopifnot(length(threshold) == 1)
  becomes <- if (above) c(other, value) else c(value, other)
  r_reclassify_threshold(r, threshold, becomes, right = right, ...)
}
