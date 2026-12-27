#' Which cells or layers have data?
#'
#' @param r raster
#' @param na.rm if `TRUE` a cell counts if it has data in at least one layer,
#'   if `FALSE` it needs data in all layers
#'
#' @return `r_hasdata_cell()` returns cell numbers, `r_hasdata_layer()` layer
#'   numbers.
#' @export
#'
#' @examples
#' r <- terra::rast(nrows = 1, ncols = 3, nlyrs = 2,
#'                  vals = c(1, NA, 3, NA, NA, NA))
#' r_hasdata_cell(r)
#' r_hasdata_layer(r)
r_hasdata_cell <- function(r, na.rm = TRUE) {
  n <- terra::values(sum(!is.na(as_rast(r))))[, 1]
  which(if (na.rm) n > 0 else n == terra::nlyr(as_rast(r)))
}


#' @rdname r_hasdata_cell
#' @export
r_hasdata_layer <- function(r) {
  which(terra::global(as_rast(r), "notNA")[, 1] > 0)
}
