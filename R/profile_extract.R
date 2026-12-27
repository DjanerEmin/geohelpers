#' Raster values along profiles
#'
#' Samples a raster at regular distances along lines. The rows are in the
#' direction of the line.
#'
#' @param r raster, for example elevation and curvature
#' @param profiles sf object with lines, as from [st_perpendicular()]
#' @param step distance between the samples in map units. By default the cell
#'   size.
#' @param method `"simple"` for the value of the cell, `"bilinear"` to
#'   interpolate
#'
#' @return Tibble with `profile` (row of `profiles`), the attributes of
#'   `profiles`, `distance` from the start, `x`, `y` and the raster values.
#' @seealso [profile_break()], [profile_slope()]
#' @export
#'
#' @examples
#' dem <- terra::rast(nrows = 5, ncols = 10, xmin = 0, xmax = 10, ymin = 0,
#'                    ymax = 5, crs = "EPSG:32632", vals = rep(1:10, 5),
#'                    names = "z")
#' line <- sf::st_sfc(sf::st_linestring(rbind(c(0.5, 2.5), c(5.5, 2.5))), crs = 32632)
#' profile_extract(dem, line)
profile_extract <- function(r, profiles, step = NULL,
                            method = c("simple", "bilinear")) {
  method <- match.arg(method)
  r <- as_rast(r)
  profiles <- match_crs(sf::st_zm(as_sf(profiles)), r)
  if (is.null(step)) {
    step <- min(terra::res(r))
  }
  lines <- sf::st_geometry(profiles)
  if (!all(sf::st_geometry_type(lines) == "LINESTRING")) {
    stop("`profiles` must contain simple lines (LINESTRING).", call. = FALSE)
  }

  points <- purrr::map(seq_along(lines), \(i) {
    xy <- unclass(lines[[i]])
    along <- c(0, cumsum(sqrt(diff(xy[, 1])^2 + diff(xy[, 2])^2)))
    # the small number keeps the last point despite rounding
    distance <- seq(0, max(along) + step * 1e-6, by = step)
    tibble::tibble(
      profile = i,
      distance = distance,
      x = stats::approx(along, xy[, 1], distance, rule = 2, ties = "ordered")$y,
      y = stats::approx(along, xy[, 2], distance, rule = 2, ties = "ordered")$y
    )
  }) |>
    purrr::list_rbind()

  values <- terra::extract(r, as.matrix(points[c("x", "y")]), method = method)
  attributes <- sf::st_drop_geometry(profiles)[points$profile, , drop = FALSE]

  tibble::as_tibble(
    cbind(points["profile"], attributes, points[c("distance", "x", "y")], values),
    .name_repair = "unique"
  )
}
