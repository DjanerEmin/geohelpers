#' @rdname r_anomaly
#' @export
r_extreme <- function(r, prob = 0.05, lower = TRUE, ...) {
  stopifnot(prob > 0, prob < 1)
  r <- as_rast(r)
  q <- apply(
    terra::values(r), 2, stats::quantile,
    probs = if (lower) prob else 1 - prob, na.rm = TRUE, names = FALSE
  )

  out <- if (lower) r < q else r > q
  out <- out * 1
  names(out) <- names(r)
  write_rast(out, ...)
}
