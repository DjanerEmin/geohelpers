#' Read a layer and clip it to an area
#'
#' @param dsn path to a vector file or geodatabase
#' @param layer name of the layer, by default the first one
#' @param aoi optional area to clip to, an sf object or the path to a vector
#'   file. It is transformed to the CRS of the layer.
#'
#' @return sf object with valid geometries.
#' @export
#'
#' @examples
#' file <- fs::file_temp(ext = "gpkg")
#' p <- sf::st_sfc(sf::st_point(c(0, 0)), sf::st_point(c(500, 0)), crs = 32632)
#' sf::st_write(sf::st_sf(id = 1:2, geometry = p), file, quiet = TRUE)
#'
#' st_read_clip(file, aoi = st_square(p[1], 100))
st_read_clip <- function(dsn, layer = NULL, aoi = NULL) {
  if (is.null(layer)) {
    layer <- sf::st_layers(dsn)$name[1]
  }
  x <- sf::st_make_valid(sf::st_read(dsn, layer = layer, quiet = TRUE))
  if (is.null(aoi)) {
    return(x)
  }

  area <- sf::st_geometry(as_sf(aoi)) |>
    sf::st_zm() |>
    match_crs(x) |>
    sf::st_make_valid() |>
    sf::st_union()

  # the attributes are not changed by clipping, so no warning is needed
  sf::st_intersection(sf::st_set_agr(x, "constant"), area)
}
