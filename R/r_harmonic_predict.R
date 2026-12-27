#' @rdname r_harmonic
#' @export
r_harmonic_predict <- function(fit, dates, period = 365.25, ...) {
  fit <- as_rast(fit)
  check_layers(fit, 3)
  omega <- 2 * pi / period

  out <-
    purrr::map(date_number(dates), \(t) {
      fit[[1]] + fit[[2]] * cos(omega * t - fit[[3]])
    }) |>
    terra::rast()
  names(out) <- as.character(dates)
  write_rast(out, ...)
}
