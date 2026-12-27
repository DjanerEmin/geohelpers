#' Bounding box as polygon or in another CRS
#'
#' @param x any object with a bounding box, see [sf::st_bbox()]
#' @param crs target CRS
#'
#' @return `st_bbox_as_sfc()` returns the bounding box as a polygon,
#'   `st_bbox_transform()` a bbox which covers the original one in the new CRS.
#' @export
#'
#' @examples
#' x <- sf::st_sfc(sf::st_point(c(10, 50)), sf::st_point(c(12, 51)), crs = 4326)
#' st_bbox_as_sfc(x)
#' st_bbox_transform(x, 32632)
st_bbox_as_sfc <- function(x) {
  sf::st_as_sfc(sf::st_bbox(x))
}


#' @rdname st_bbox_as_sfc
#' @export
st_bbox_transform <- function(x, crs) {
  sf::st_transform(sf::st_bbox(x), sf::st_crs(crs))
}
