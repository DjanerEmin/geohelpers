#' Find the closest date
#'
#' @param among vector of dates to pick from, `NA`s are ignored
#' @param to the target date(s)
#'
#' @return A `Date` vector with one date for each element of `to`. If two dates
#'   are equally close, the earlier one is returned.
#' @export
#'
#' @examples
#' dates <- as.Date(c("2010-01-01", "2010-05-01"))
#' closest_date(dates, to = "2010-01-05")
closest_date <- function(among, to) {
  among <- sort(as.Date(among)) # drops NA
  to <- as.Date(to)
  stopifnot(length(among) > 0, !anyNA(to))

  idx <- purrr::map_int(seq_along(to), \(i) which.min(abs(among - to[i])))
  among[idx]
}
