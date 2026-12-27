harmonic_design <- function(time, period) {
  omega <- 2 * pi / period
  cbind(1, cos(omega * time), sin(omega * time))
}


# mean, amplitude and phase of one series
harmonic_coef <- function(value, design) {
  ok <- !is.na(value)
  if (sum(ok) < 3) {
    return(rep(NA_real_, 3))
  }
  fit <- stats::lm.fit(design[ok, , drop = FALSE], value[ok])
  if (fit$rank < 3) {
    return(rep(NA_real_, 3))
  }
  b <- unname(fit$coefficients)
  c(b[1], sqrt(b[2]^2 + b[3]^2), atan2(b[3], b[2]) %% (2 * pi))
}
