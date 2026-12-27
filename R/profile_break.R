#' Find the edge in a profile
#'
#' Smooths the profile with a spline and returns the distance with the strongest
#' curvature. By default this is the most convex place, where a slope flattens
#' out at the top, such as the upper edge of a river bank.
#'
#' @param z elevations along the profile, `NA`s are ignored
#' @param distance distance of each elevation from the start
#' @param type `"convex"` for the upper edge, `"concave"` for the foot of the
#'   slope
#' @param df degrees of freedom of the spline. Lower values smooth more.
#'
#' @return The distance of the edge, `NA` if there are fewer than `df + 1`
#'   elevations.
#' @export
#'
#' @examples
#' # flat, then a slope from 10 to 20, then flat
#' distance <- 0:30
#' z <- pmin(pmax(distance - 10, 0), 10)
#' profile_break(z, distance)
#' profile_break(z, distance, type = "concave")
profile_break <- function(z, distance = seq_along(z), type = c("convex", "concave"),
                          df = 12) {
  type <- match.arg(type)
  stopifnot(length(z) == length(distance))
  ok <- !is.na(z) & !is.na(distance)
  if (length(unique(distance[ok])) <= df) {
    return(NA_real_)
  }

  spline <- stats::smooth.spline(distance[ok], z[ok], df = df)
  at <- seq(min(distance[ok]), max(distance[ok]), length.out = 501)
  curvature <- stats::predict(spline, x = at, deriv = 2)$y

  at[if (type == "convex") which.min(curvature) else which.max(curvature)]
}
