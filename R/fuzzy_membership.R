#' Fuzzy membership
#'
#' Rescales a factor to a score between 0 and 1.
#'
#' @details
#' `breaks` depends on the shape:
#'
#' * `"trapezoid"`: four corners, 0 up to the first, 1 between the second and
#'   the third, 0 from the fourth
#' * `"triangular"`: three corners, 1 at the second
#' * `"linear"`: two values, 1 up to the first and 0 from the second. With a
#'   single value the first one is 0.
#' * `"normal"`: mean and standard deviation
#'
#' @param x numeric vector or raster
#' @param shape shape of the function
#' @param breaks corners of the function in increasing order, see details
#' @param ... passed to [terra::writeRaster()] if `x` is a raster
#'
#' @return Same type as `x`, with values between 0 and 1.
#' @export
#'
#' @examples
#' fuzzy_membership(0:8, "trapezoid", breaks = c(1, 3, 5, 7))
#'
#' # weights for the months, highest in summer
#' fuzzy_membership(1:12, "trapezoid", breaks = c(2.5, 5.5, 7.5, 10.5))
#'
#' # steep slopes are not suitable
#' fuzzy_membership(c(0, 5, 10, 30), "linear", breaks = 20)
fuzzy_membership <- function(x, shape = c("trapezoid", "triangular", "linear", "normal"),
                             breaks, ...) {
  shape <- match.arg(shape)
  if (shape == "linear" && length(breaks) == 1) {
    breaks <- c(0, breaks)
  }
  n <- c(trapezoid = 4, triangular = 3, linear = 2, normal = 2)[[shape]]
  if (length(breaks) != n) {
    stop("Shape \"", shape, "\" needs ", n, " `breaks`.", call. = FALSE)
  }
  if (shape != "normal" && is.unsorted(breaks)) {
    stop("`breaks` must be in increasing order.", call. = FALSE)
  }

  f <- switch(
    shape,
    trapezoid = \(v) pmin(rise(v, breaks[1], breaks[2]), fall(v, breaks[3], breaks[4])),
    triangular = \(v) pmin(rise(v, breaks[1], breaks[2]), fall(v, breaks[2], breaks[3])),
    linear = \(v) fall(v, breaks[1], breaks[2]),
    normal = \(v) exp(-(v - breaks[1])^2 / (2 * breaks[2]^2))
  )

  if (is.numeric(x)) {
    return(f(x))
  }
  x <- as_rast(x)
  out <- terra::rast(x, vals = f(terra::values(x)))
  names(out) <- names(x)
  write_rast(out, ...)
}


# 0 up to `from`, 1 from `to`. A step if both are the same.
rise <- function(v, from, to) {
  if (from == to) {
    return(as.numeric(v >= from))
  }
  pmin(pmax((v - from) / (to - from), 0), 1)
}


# 1 up to `from`, 0 from `to`
fall <- function(v, from, to) {
  rise(-v, -to, -from)
}
