#' Deviation from a reference area
#'
#' `r_anomaly()` subtracts the mean of a reference area (for example a forest
#' stand) from each layer, which removes the season. `r_extreme()` marks the
#' cells in the lowest or highest part of each layer. The sum over all layers
#' then shows where this happens again and again.
#'
#' @param r raster with one layer per date
#' @param aoi sf object with the reference area. `NULL` uses the whole raster.
#' @param relative divide by the mean?
#' @param prob share of the cells to mark in each layer
#' @param lower mark the lowest values? Otherwise the highest.
#' @param ... passed to [terra::writeRaster()]
#'
#' @return `r_anomaly()` returns the deviations, `r_extreme()` a raster with `1`
#'   for the marked cells and `0` for the others.
#' @export
#'
#' @examples
#' r <- terra::rast(nrows = 1, ncols = 5, nlyrs = 2,
#'                  vals = c(1, 5, 5, 6, 8, 2, 9, 9, 9, 11))
#' terra::values(r_anomaly(r))
#' terra::values(sum(r_extreme(r, prob = 0.2)))
r_anomaly <- function(r, aoi = NULL, relative = FALSE, ...) {
  r <- as_rast(r)
  area <- if (is.null(aoi)) r else r_crop(r, aoi, mask = TRUE)
  m <- terra::global(area, "mean", na.rm = TRUE)[, 1]

  out <- r - m
  if (relative) {
    out <- out / m
  }
  names(out) <- names(r)
  write_rast(out, ...)
}
