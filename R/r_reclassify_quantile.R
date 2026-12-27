#' @rdname r_reclassify_threshold
#' @order 2
#' @export
r_reclassify_quantile <- function(r, n = 10, ...) {
  r <- as_rast(r)
  check_layers(r, 1)
  stopifnot(n >= 2)

  threshold <- stats::quantile(
    terra::values(r),
    probs = seq_len(n - 1) / n,
    na.rm = TRUE,
    names = FALSE
  )
  if (anyDuplicated(threshold)) {
    stop("Too many equal values for ", n, " classes, use a smaller `n`.", call. = FALSE)
  }
  r_reclassify_threshold(r, threshold, becomes = seq_len(n), ...)
}
