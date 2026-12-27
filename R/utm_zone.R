#' UTM zone
#'
#' Finds the UTM zone, including the exceptions for Norway and Svalbard.
#'
#' @param x longitude, or a spatial object (sf or raster), of which the centre
#'   is used
#' @param y latitude, if `x` is a longitude
#' @param epsg return the EPSG code (WGS 84 / UTM) instead of the name?
#'
#' @return Character vector such as `"32N"`, or integer EPSG codes if
#'   `epsg = TRUE`. `NA` outside of 80 degrees south to 84 degrees north.
#' @export
#'
#' @examples
#' utm_zone(11, 48)
#' utm_zone(11, 48, epsg = TRUE)
#'
#' x <- sf::st_sfc(sf::st_point(c(-70, -33)), crs = 4326)
#' utm_zone(x)
utm_zone <- function(x, y = NULL, epsg = FALSE) {
  if (!is.numeric(x)) {
    centre <- if (inherits(x, c("sf", "sfc"))) {
      sf::st_centroid(sf::st_union(sf::st_zm(sf::st_geometry(x))))
    } else {
      sf::st_centroid(st_bbox_as_sfc(x))
    }
    if (is.na(sf::st_crs(centre))) {
      stop("`x` has no CRS.", call. = FALSE)
    }
    xy <- sf::st_coordinates(sf::st_transform(centre, 4326))
    x <- xy[[1, "X"]]
    y <- xy[[1, "Y"]]
  }
  stopifnot(is.numeric(y), length(x) == length(y))

  zone <- floor(((x + 180) %% 360) / 6) + 1

  # south-west Norway and Svalbard
  zone[which(y >= 56 & y < 64 & x >= 3 & x < 12)] <- 32
  svalbard <- which(y >= 72 & x >= 0 & x < 42)
  zone[svalbard] <- c(31, 33, 35, 37)[findInterval(x[svalbard], c(0, 9, 21, 33))]
  zone[which(y < -80 | y > 84)] <- NA

  if (epsg) {
    return(as.integer(ifelse(y >= 0, 32600, 32700) + zone))
  }
  ifelse(is.na(zone), NA_character_, paste0(zone, ifelse(y >= 0, "N", "S")))
}
