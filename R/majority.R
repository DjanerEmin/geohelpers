#' Most frequent value
#'
#' @param x a vector, `NA`s are ignored
#'
#' @return The most frequent value, of the same type as `x`. With ties the
#'   smallest value is returned.
#' @export
#'
#' @examples
#' majority(c(1, 2, 2))
#' majority(c("forest", "water", "forest"))
majority <- function(x) {
  x <- x[!is.na(x)]
  values <- sort(unique(x))
  values[which.max(tabulate(match(x, values), nbins = length(values)))]
}
