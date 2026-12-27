#' Percent of the total
#'
#' @param x numeric vector
#' @param digits number of digits to round to
#' @param na.rm ignore `NA`s in the total?
#'
#' @return Numeric vector, `x` as percent of its sum.
#' @export
#'
#' @examples
#' percent_of_total(c(1, 1, 2))
percent_of_total <- function(x, digits = 2, na.rm = FALSE) {
  round(100 * x / sum(x, na.rm = na.rm), digits)
}
