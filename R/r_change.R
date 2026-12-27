#' Change between two rasters
#'
#' @param t1,t2 rasters of the first and the second date
#' @param method
#' * `"difference"`: `t2 - t1`
#' * `"relative"`: `(t2 - t1) / t1`
#' * `"residuals"`: residuals of a linear model `t2 ~ t1`, see [r_residuals()].
#'   This removes changes which affect the whole image, such as another season.
#' @param ... passed to [terra::writeRaster()]
#'
#' @return Raster, positive where the value has increased (or is higher than
#'   expected).
#' @export
#'
#' @examples
#' t1 <- terra::rast(nrows = 1, ncols = 3, vals = c(1, 2, 4))
#' t2 <- terra::rast(nrows = 1, ncols = 3, vals = c(2, 2, 2))
#' terra::values(r_change(t1, t2))
#' terra::values(r_change(t1, t2, "relative"))
r_change <- function(t1, t2, method = c("difference", "relative", "residuals"),
                     ...) {
  method <- match.arg(method)
  t1 <- as_rast(t1)
  t2 <- as_rast(t2)

  out <- switch(
    method,
    difference = t2 - t1,
    relative = (t2 - t1) / t1,
    residuals = r_residuals(t1, t2)
  )
  write_rast(out, ...)
}
