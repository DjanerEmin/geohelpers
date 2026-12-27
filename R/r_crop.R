#' Crop to an area of interest
#'
#' Like [terra::crop()], but transforms the area to the CRS of the raster first
#' and can add a buffer.
#'
#' @param r raster
#' @param aoi sf object, or the path to a vector file
#' @param buffer distance to add around `aoi`, in map units of the raster
#'   (metres if the raster is in longitude/latitude)
#' @param mask set the cells outside of the area to `NA`? A cell is inside if its
#'   centre is.
#' @param ... passed to [terra::writeRaster()]
#'
#' @return Cropped raster.
#' @export
#'
#' @examples
#' r <- terra::rast(nrows = 10, ncols = 10, xmin = 0, xmax = 100, ymin = 0,
#'                  ymax = 100, crs = "EPSG:32632", vals = 1:100)
#' aoi <- st_square(sf::st_sfc(sf::st_point(c(50, 50)), crs = 32632), 20)
#' r_crop(r, aoi)
#' r_crop(r, aoi, buffer = 10)
r_crop <- function(r, aoi, buffer = 0, mask = FALSE, ...) {
  r <- as_rast(r)
  aoi <- sf::st_geometry(as_sf(aoi)) |>
    sf::st_zm() |>
    match_crs(r)

  if (buffer != 0) {
    aoi <- sf::st_buffer(aoi, buffer)
  }
  terra::crop(r, terra::vect(aoi), mask = mask, touches = FALSE) |>
    write_rast(...)
}
