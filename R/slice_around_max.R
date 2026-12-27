#' Rows around the maximum
#'
#' Keeps the row with the largest value of a column and its `n` neighbours on
#' each side, for example to look for the top of an edge close to the strongest
#' curvature.
#'
#' @param data a data frame or matrix
#' @param column name or number of the column
#' @param n number of rows to keep before and after the maximum
#'
#' @return The same type as `data`. No rows if the column has only `NA`s.
#' @export
#'
#' @examples
#' slice_around_max(data.frame(id = 1:5, z = c(1, 2, 9, 3, 1)), "z", n = 1)
slice_around_max <- function(data, column, n = 0) {
  m <- which.max(data[, column, drop = TRUE])
  if (length(m) == 0) {
    return(data[0, , drop = FALSE])
  }
  data[max(1, m - n):min(nrow(data), m + n), , drop = FALSE]
}
