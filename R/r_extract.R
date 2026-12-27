#' Extract cell values together with the attributes
#'
#' Extracts all cells within polygons (or at points) and joins the attributes of
#' the vector, one row per cell.
#'
#' @param r raster
#' @param y sf object, or the path to a vector file. It is transformed to the
#'   CRS of the raster.
#' @param ... further arguments to [terra::extract()], for example
#'   `xy = TRUE` or `cells = TRUE`
#'
#' @return Tibble with the row number of `y` (`ID`), the raster values and the
#'   attributes of `y`. Attributes with the same name as another column get the
#'   suffix `_attr`.
#' @export
#'
#' @examples
#' r <- terra::rast(nrows = 2, ncols = 2, xmin = 0, xmax = 2, ymin = 0, ymax = 2,
#'                  crs = "EPSG:32632", vals = 1:4, names = "value")
#' p <- sf::st_sf(class = c("a", "b"), geometry = sf::st_sfc(
#'   sf::st_point(c(0.5, 1.5)), sf::st_point(c(1.5, 0.5)), crs = 32632
#' ))
#' r_extract(r, p)
r_extract <- function(r, y, ...) {
  r <- as_rast(r)
  y <- match_crs(sf::st_zm(as_sf(y)), r)

  values <- terra::extract(r, terra::vect(sf::st_geometry(y)), ID = TRUE, ...)
  attributes <- tibble::as_tibble(sf::st_drop_geometry(y))

  clash <- names(attributes) %in% names(values)
  names(attributes)[clash] <- paste0(names(attributes)[clash], "_attr")

  tibble::as_tibble(cbind(values, attributes[values$ID, , drop = FALSE]))
}
