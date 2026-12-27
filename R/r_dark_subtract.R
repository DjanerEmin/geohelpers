#' Dark object subtraction
#'
#' Subtracts the darkest value of each layer, a simple correction for
#' atmospheric haze.
#'
#' @param r raster with one layer per band
#' @param dark values to subtract, one per layer. By default the minimum of
#'   each layer of `r`. If `r` is a small crop, calculate the minimum on the
#'   full scene and give it here.
#' @param ... passed to [terra::writeRaster()]
#'
#' @return Raster with the same layers as `r`.
#' @export
#'
#' @examples
#' r <- terra::rast(nrows = 2, ncols = 2, nlyrs = 2, vals = c(5:8, 11:14))
#' terra::values(r_dark_subtract(r))
r_dark_subtract <- function(r, dark = NULL, ...) {
  r <- as_rast(r)

  if (is.null(dark)) {
    dark <- terra::global(r, "min", na.rm = TRUE)[, 1]
  }
  if (!length(dark) %in% c(1, terra::nlyr(r))) {
    stop("`dark` needs one value per layer.", call. = FALSE)
  }

  out <- r - dark
  names(out) <- names(r)
  write_rast(out, ...)
}
