#' Smooth a classification
#'
#' Replaces each cell by the most frequent class in a moving window. With
#' several windows the filter is applied one after the other, for example first
#' 5x5 and then 3x3. Ties go to the smallest class.
#'
#' @param r classified raster
#' @param window size(s) of the window in cells, odd numbers
#' @param ... passed to [terra::writeRaster()]
#'
#' @return Smoothed raster. Cells without data stay `NA`.
#' @export
#'
#' @examples
#' m <- matrix(1, 5, 5)
#' m[3, 3] <- 2
#' terra::unique(r_smooth_modal(terra::rast(m), window = 3))
r_smooth_modal <- function(r, window = c(5, 3), ...) {
  stopifnot(all(window %% 2 == 1))
  r <- as_rast(r)

  purrr::reduce(window, .init = r, \(x, w) {
    terra::focal(x, w = w, fun = "modal", na.rm = TRUE, na.policy = "omit")
  }) |>
    stats::setNames(names(r)) |>
    write_rast(...)
}
