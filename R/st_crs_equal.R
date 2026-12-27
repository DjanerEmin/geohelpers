#' Do two objects have the same CRS?
#'
#' @param x,y spatial objects, vector or raster
#'
#' @return `TRUE` or `FALSE`
#' @export
#'
#' @examples
#' x <- sf::st_sfc(sf::st_point(c(10, 50)), crs = 4326)
#' st_crs_equal(x, sf::st_transform(x, 32632))
st_crs_equal <- function(x, y) {
  isTRUE(sf::st_crs(x) == sf::st_crs(y))
}
