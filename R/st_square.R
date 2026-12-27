#' Square around the centre of some features
#'
#' Makes a region of interest around one or more events. With several features
#' the centre of their convex hull is used.
#'
#' @param x sf object in a projected CRS
#' @param radius distance from the centre to the sides, in map units
#'
#' @return `sfc` with one polygon.
#' @export
#'
#' @examples
#' x <- sf::st_sfc(sf::st_point(c(0, 0)), sf::st_point(c(10, 0)), crs = 32632)
#' sf::st_bbox(st_square(x, 100))
st_square <- function(x, radius) {
  if (isTRUE(sf::st_is_longlat(x))) {
    stop("`x` must be in a projected CRS.", call. = FALSE)
  }
  centre <- sf::st_geometry(x) |>
    sf::st_zm() |>
    sf::st_union() |>
    sf::st_convex_hull() |>
    sf::st_centroid() |>
    sf::st_coordinates()

  sf::st_bbox(
    c(
      xmin = centre[[1, "X"]] - radius,
      ymin = centre[[1, "Y"]] - radius,
      xmax = centre[[1, "X"]] + radius,
      ymax = centre[[1, "Y"]] + radius
    ),
    crs = sf::st_crs(x)
  ) |>
    sf::st_as_sfc()
}
