#' Profiles perpendicular to a line
#'
#' Draws lines at a right angle to each segment of a line, for example to get
#' cross sections along a river. The profiles start at the end of each segment.
#'
#' @param x sf object with lines in a projected CRS
#' @param d length of the profiles on each side, in map units
#' @param segmentize add vertices so that no segment (and so no gap between the
#'   profiles) is longer than this. `NULL` uses the vertices as they are.
#'
#' @return sf object with the columns `line` (row of `x`), `vertex` and `side`
#'   (`"left"` or `"right"`, seen in the direction of the line). Each profile
#'   starts on the line and points outwards.
#' @seealso [profile_extract()]
#' @export
#'
#' @examples
#' river <- sf::st_sfc(sf::st_linestring(rbind(c(0, 0), c(0, 30))), crs = 32632)
#' st_perpendicular(river, d = 5, segmentize = 10)
st_perpendicular <- function(x, d, segmentize = NULL) {
  if (isTRUE(sf::st_is_longlat(x))) {
    stop("`x` must be in a projected CRS.", call. = FALSE)
  }
  g <- sf::st_zm(sf::st_geometry(x))
  if (!all(sf::st_dimension(g) == 1)) {
    stop("`x` must contain lines.", call. = FALSE)
  }
  if (!is.null(segmentize)) {
    g <- sf::st_segmentize(g, segmentize)
  }

  profiles <- purrr::map(seq_along(g), \(i) {
    # a multilinestring is a list of separate lines
    parts <- if (is.list(g[[i]])) unclass(g[[i]]) else list(unclass(g[[i]]))
    n_before <- cumsum(c(0, purrr::map_int(parts, nrow)))
    purrr::map2(parts, n_before[seq_along(parts)], \(xy, n) {
      perpendicular(xy, d, line = i, n_before = n)
    }) |>
      purrr::list_rbind()
  }) |>
    purrr::list_rbind()

  geometry <- purrr::pmap(
    profiles[c("x1", "y1", "x2", "y2")],
    \(x1, y1, x2, y2) sf::st_linestring(rbind(c(x1, y1), c(x2, y2)))
  )
  sf::st_sf(
    profiles[c("line", "vertex", "side")],
    geometry = sf::st_sfc(geometry, crs = sf::st_crs(x))
  )
}


# start and end points of the profiles for one matrix of vertices
perpendicular <- function(xy, d, line, n_before) {
  n <- nrow(xy)
  dx <- diff(xy[, 1])
  dy <- diff(xy[, 2])
  len <- sqrt(dx^2 + dy^2)
  ok <- which(len > 0)
  end <- xy[ok + 1, , drop = FALSE]

  # the direction vector, turned by 90 degrees to the left
  side_x <- -dy[ok] / len[ok] * d
  side_y <- dx[ok] / len[ok] * d

  purrr::map2(c("left", "right"), c(1, -1), \(side, sign) {
    tibble::tibble(
      line = line,
      vertex = as.integer(n_before + ok + 1),
      side = side,
      x1 = end[, 1],
      y1 = end[, 2],
      x2 = end[, 1] + sign * side_x,
      y2 = end[, 2] + sign * side_y
    )
  }) |>
    purrr::list_rbind()
}
