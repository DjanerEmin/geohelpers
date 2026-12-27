#' Otsu threshold
#'
#' Finds the threshold which separates the values best into two groups (largest
#' variance between the groups), for example change and no change.
#'
#' @param x numeric vector or a raster
#' @param levels number of histogram bins
#'
#' @return The threshold. Values up to it belong to the lower group, so it can
#'   be passed on to [r_reclassify_threshold()] or [r_harden()].
#' @references Otsu, N. (1979). A threshold selection method from gray-level
#'   histograms. IEEE Transactions on Systems, Man, and Cybernetics, 9(1), 62-66.
#' @export
#'
#' @examples
#' otsu(c(1, 2, 1, 2, 9, 10, 9, 10))
otsu <- function(x, levels = 256) {
  if (!is.numeric(x)) {
    x <- terra::values(as_rast(x))
  }
  x <- x[is.finite(x)]
  if (length(unique(x)) < 2) {
    stop("`x` needs at least two different values.", call. = FALSE)
  }

  breaks <- seq(min(x), max(x), length.out = levels + 1)
  mids <- (breaks[-1] + breaks[-length(breaks)]) / 2
  bin <- findInterval(x, breaks, rightmost.closed = TRUE, left.open = TRUE)
  bin <- pmax(bin, 1)
  p <- tabulate(bin, nbins = levels) / length(x)

  # variance between the groups for a cut after each bin
  weight <- cumsum(p)[-levels]
  mean_low <- cumsum(p * mids)[-levels]
  between <- (sum(p * mids) * weight - mean_low)^2 / (weight * (1 - weight))
  between[!is.finite(between)] <- -Inf

  # an empty gap between the groups gives several equally good cuts
  best <- which(between >= max(between) * (1 - 1e-9))
  mean(breaks[best + 1])
}
