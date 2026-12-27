#' @rdname fit_harmonic
#' @export
predict_harmonic <- function(fit, time) {
  omega <- 2 * pi / fit$period
  fit$mean + fit$amplitude * cos(omega * date_number(time) - fit$phase)
}
