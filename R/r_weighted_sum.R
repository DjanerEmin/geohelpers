#' Weighted sum of factors
#'
#' Combines standardised factors into one score (weighted linear combination).
#'
#' @param r raster with one layer per factor
#' @param weights numeric vector, one weight per layer. A named vector is matched
#'   to the layers by name, so the order does not matter.
#' @param ... passed to [terra::writeRaster()]
#'
#' @return Raster with one layer. Cells with `NA` in any factor are `NA`.
#' @seealso [ahp_weights()], [fuzzy_membership()]
#' @export
#'
#' @examples
#' r <- terra::rast(nrows = 1, ncols = 2, nlyrs = 2, vals = c(1, 0, 0.5, 1),
#'                  names = c("slope", "roads"))
#' terra::values(r_weighted_sum(r, c(roads = 0.75, slope = 0.25)))
r_weighted_sum <- function(r, weights, ...) {
  r <- as_rast(r)
  if (length(weights) != terra::nlyr(r)) {
    stop("`weights` needs one value per layer.", call. = FALSE)
  }
  if (!is.null(names(weights))) {
    if (!setequal(names(weights), names(r)) || anyDuplicated(names(r))) {
      stop("The names of `weights` and the layers do not match.", call. = FALSE)
    }
    weights <- weights[names(r)]
  }
  if (abs(sum(weights) - 1) > 1e-6) {
    warning("The weights do not sum up to 1.", call. = FALSE)
  }

  out <- sum(r * unname(weights))
  names(out) <- "score"
  write_rast(out, ...)
}
