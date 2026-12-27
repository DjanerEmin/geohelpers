#' Band names
#'
#' Common band orders, ready to use with `names(r) <-`.
#'
#' @param x `"s2"` for a 10-band Sentinel-2 stack (B2, B3, B4, B5, B6, B7, B8,
#'   B8A, B11, B12), `"rgb"` or `"rgbnir"`
#' @param lower return lower case names?
#'
#' @return Character vector.
#' @export
#'
#' @examples
#' bandnames()
#' bandnames("rgbnir", lower = TRUE)
bandnames <- function(x = c("s2", "rgb", "rgbnir"), lower = FALSE) {
  x <- match.arg(x)
  out <- switch(
    x,
    s2 = c("B", "G", "R", "RE1", "RE2", "RE3", "NIR1", "NIR2", "SWIR1", "SWIR2"),
    rgb = c("R", "G", "B"),
    rgbnir = c("R", "G", "B", "NIR")
  )
  if (lower) tolower(out) else out
}
