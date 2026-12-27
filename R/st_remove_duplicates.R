#' Remove duplicated geometries
#'
#' Keeps the first feature of each geometry, with its attributes. Only exact
#' copies are removed (same coordinates in the same order).
#'
#' @param x sf or sfc object
#'
#' @return Same type as `x`.
#' @export
#'
#' @examples
#' p <- sf::st_sfc(sf::st_point(c(0, 0)), sf::st_point(c(0, 0)), sf::st_point(c(1, 1)))
#' st_remove_duplicates(sf::st_sf(id = 1:3, geometry = p))
st_remove_duplicates <- function(x) {
  keep <- !duplicated(unclass(sf::st_as_binary(sf::st_geometry(x))))
  if (inherits(x, "sf")) x[keep, ] else x[keep]
}
