#' Convert a classified raster to polygons
#'
#' One polygon for each connected area with the same value.
#'
#' @param r raster with one layer
#'
#' @return sf object with valid polygons and the cell value as attribute.
#' @export
#'
#' @examples
#' r_vectorize(terra::rast(matrix(c(1, 2, 1), 1), crs = "EPSG:32632"))
r_vectorize <- function(r) {
  r <- as_rast(r)
  check_layers(r, 1)

  x <- terra::as.polygons(r, aggregate = TRUE) |>
    sf::st_as_sf() |>
    sf::st_make_valid()

  suppressWarnings(sf::st_cast(sf::st_cast(x, "MULTIPOLYGON"), "POLYGON"))
}
