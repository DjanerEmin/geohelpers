#' Average slope of a profile
#'
#' Slope between the start of the profile and one or more distances.
#'
#' @inheritParams profile_break
#' @param to distance(s) from the start up to which the slope is calculated
#'
#' @return Slope in percent, positive if the profile rises. `NA` if the profile
#'   is shorter than `to` or has no elevations there.
#' @export
#'
#' @examples
#' profile_slope(z = c(0, 1, 2, 2), distance = c(0, 10, 20, 30), to = c(20, 30))
profile_slope <- function(z, distance, to) {
  stopifnot(length(z) == length(distance), all(to > 0))
  if (sum(!is.na(z)) < 2) {
    return(rep(NA_real_, length(to)))
  }
  start <- min(distance)
  z_at <- \(d) stats::approx(distance, z, xout = start + d)$y
  100 * (z_at(to) - z_at(0)) / to
}
