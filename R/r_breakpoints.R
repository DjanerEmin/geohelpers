#' @rdname fit_breakpoints
#' @export
r_breakpoints <- function(r, dates, n = 2, weights = NULL, ...) {
  need_package("segmented", "breakpoints")
  r <- as_rast(r)
  day <- date_number(dates)
  check_layers(r, length(day))

  out <- terra::app(r, \(v) find_breakpoints(v, day, n = n, weights = weights))
  names(out) <- c(paste0("date_", seq_len(n)), paste0("value_", seq_len(n)))
  write_rast(out, ...)
}
