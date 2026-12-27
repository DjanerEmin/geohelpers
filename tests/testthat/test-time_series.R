month <- 1:24
cycle <- 0.6 + 0.2 * cos(2 * pi * month / 12 - 3)

test_that("fit_harmonic() finds the parameters", {
  fit <- fit_harmonic(cycle, month, period = 12)
  expect_equal(c(fit$mean, fit$amplitude, fit$phase), c(0.6, 0.2, 3))
  expect_equal(fit$fitted, cycle)
  expect_equal(predict_harmonic(fit, 25:36), cycle[1:12])
})

test_that("fit_harmonic() accepts NA and dates, and needs three values", {
  y <- cycle
  y[c(2, 9)] <- NA
  expect_equal(fit_harmonic(y, month, 12)$phase, 3)
  expect_true(is.na(fit_harmonic(cycle[1:2], 1:2, 12)$mean))
  # the same month in three years does not define a cycle
  expect_true(is.na(fit_harmonic(1:3, c(1, 13, 25), 12)$mean))

  date <- as.Date("2020-01-15") + seq(0, 700, 25)
  y <- 5 + 2 * cos(2 * pi * as.numeric(date) / 365.25 - 1)
  expect_equal(fit_harmonic(y, date)$phase, 1)
})

test_that("r_harmonic() gives the same as fit_harmonic()", {
  # 3 cells: a cycle, the cycle with NA, and no data
  v <- rbind(cycle, replace(cycle * 2, 5, NA), NA)
  r <- terra::rast(nrows = 1, ncols = 3, nlyrs = 24, vals = v)
  fit <- r_harmonic(r, month, period = 12)
  expect_equal(names(fit), c("mean", "amplitude", "phase"))
  expect_equal(terra::values(fit), rbind(c(0.6, 0.2, 3), c(1.2, 0.4, 3), NA), ignore_attr = TRUE)

  p <- r_harmonic_predict(fit, 25:26, period = 12)
  expect_equal(terra::values(p)[1:2, ], rbind(cycle[1:2], 2 * cycle[1:2]), ignore_attr = TRUE)
  expect_error(r_harmonic(r, 1:3), "layer")
})

test_that("breakpoints are found", {
  skip_if_not_installed("segmented")
  date <- as.Date("2020-01-01") + 0:60 * 5
  day <- 0:60 * 5
  y <- 10 - 0.1 * pmax(day - 100, 0) + 0.1 * pmax(day - 200, 0)
  set.seed(1)
  noisy <- y + rnorm(61, sd = 0.02)

  out <- fit_breakpoints(noisy, date, n = 2)
  expect_s3_class(out$date, "Date")
  expect_lt(max(abs(as.numeric(out$date - as.Date("2020-01-01")) - c(100, 200))), 3)
  expect_equal(out$value, c(10, 0), tolerance = 0.05)

  # weights are used: observations with almost no weight do not matter
  bad <- replace(noisy, 61, 100)
  out <- fit_breakpoints(bad, day, n = 2, weights = replace(rep(1, 61), 61, 1e-9))
  expect_lt(max(abs(out$date - c(100, 200))), 3)

  r <- terra::rast(nrows = 1, ncols = 3, nlyrs = 61, vals = rbind(noisy, 1, NA))
  out <- r_breakpoints(r, date, n = 2)
  expect_equal(names(out), c("date_1", "date_2", "value_1", "value_2"))
  expect_lt(max(abs(terra::values(out)[1, 1:2] - as.numeric(as.Date("2020-01-01")) - c(100, 200))), 3)
  expect_true(all(is.na(terra::values(out)[2:3, ])))
})

test_that("too few observations give NA", {
  skip_if_not_installed("segmented")
  expect_true(all(is.na(fit_breakpoints(1:4, 1:4, n = 2)$value)))
})

test_that("r_anomaly() and r_extreme() work per layer", {
  r <- c(row_rast(1, 5, 5, 6, 8), row_rast(2, 9, 9, 9, 11))
  expect_equal(terra::values(r_anomaly(r)), cbind(c(-4, 0, 0, 1, 3), c(-6, 1, 1, 1, 3)), ignore_attr = TRUE)
  expect_equal(vals(r_anomaly(r, relative = TRUE)), c(-4, 0, 0, 1, 3) / 5)
  # reference area: the first two cells, mean 3 and 5.5
  aoi <- sf::st_as_sfc(sf::st_bbox(c(xmin = 0, ymin = 0, xmax = 2, ymax = 1), crs = 32632))
  expect_equal(terra::values(r_anomaly(r, aoi))[1, ], c(-2, -3.5), ignore_attr = TRUE)

  expect_equal(vals(sum(r_extreme(r, 0.2))), c(2, 0, 0, 0, 0))
  expect_equal(vals(r_extreme(r, 0.2, lower = FALSE)), c(0, 0, 0, 0, 1))
})
