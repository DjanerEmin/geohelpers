# numeric vector with n positions followed by n fitted values
find_breakpoints <- function(value, day, n, weights = NULL) {
  none <- rep(NA_real_, 2 * n)
  d <- data.frame(value = value, day = day)
  d$w <- if (is.null(weights)) 1 else weights
  d <- d[stats::complete.cases(d), ]

  # each segment needs at least two observations
  if (nrow(d) < 2 * (n + 1) || length(unique(d$value)) < 2) {
    return(none)
  }
  # small numbers are numerically more stable
  start <- min(d$day)
  d$day <- d$day - start

  w <- NULL # column of d
  s <- tryCatch(
    suppressWarnings({
      model <- stats::lm(value ~ day, data = d, weights = w)
      segmented::segmented(model, seg.Z = ~day, npsi = n)
    }),
    error = \(e) NULL
  )
  if (!inherits(s, "segmented") || NROW(s$psi) != n) {
    return(none)
  }
  position <- sort(unname(s$psi[, "Est."]))
  fitted <- stats::predict(s, newdata = data.frame(day = position))
  c(position + start, unname(fitted))
}
