# change in band 1 and band 2 for each cell
d1 <- c(0, 1, 0, -1, 3, 0, NA)
d2 <- c(1, 0, -1, 0, 4, 0, 1)
t1 <- c(row_rast(rep(10, 7)), row_rast(rep(20, 7)))
t2 <- t1 + c(row_rast(d1), row_rast(d2))

test_that("r_cva() returns angle and magnitude", {
  out <- r_cva(t1, t2)
  expect_equal(names(out), c("angle", "magnitude"))
  expect_equal(vals(out$angle), c(0, 90, 180, 270, atan(3 / 4) * 180 / pi, 0, NA))
  expect_equal(vals(out$magnitude), c(1, 1, 1, 1, 5, 0, NA))
})

test_that("r_cva() removes small changes", {
  expect_equal(vals(r_cva(t1, t2, threshold = 2)$magnitude), c(NA, NA, NA, NA, 5, NA, NA))
  expect_equal(which(!is.na(vals(r_cva(t1, t2, threshold = 1)$angle))), 1:5)
  # the median of 1, 1, 1, 1, 5 is 1
  expect_equal(which(!is.na(vals(r_cva(t1, t2, tmf = 1.5)$angle))), 5)
  expect_error(r_cva(t1, t2, threshold = 1, tmf = 1), "either")
  expect_error(r_cva(t1[[1]], t2), "layer")
})

test_that("plot_cva() builds a plot", {
  skip_if_not_installed("ggplot2")
  expect_no_error(ggplot2::ggplot_build(plot_cva(r_cva(t1, t2, threshold = 1))))
  x <- data.frame(angle = c(1, 350), magnitude = 1:2, change = c(TRUE, FALSE))
  b <- ggplot2::ggplot_build(plot_cva(x, "change"))
  expect_setequal(b$data[[1]]$colour, c("#C95C35", "#0A7575"))
})

test_that("r_change() is positive for an increase", {
  a <- row_rast(1, 2, 4)
  b <- row_rast(2, 2, 2)
  expect_equal(vals(r_change(a, b)), c(1, 0, -2))
  expect_equal(vals(r_change(a, b, "relative")), c(1, 0, -0.5))
  expect_equal(vals(r_change(a, b, "residuals")), c(0, 0, 0))
})

test_that("r_residuals() keeps cells with NA in place", {
  x <- c(1, 2, NA, 4, 5)
  y <- c(2, 5, 6, NA, 9)
  expected <- unname(stats::residuals(stats::lm(y ~ x, na.action = stats::na.exclude)))
  expect_equal(vals(r_residuals(row_rast(x), row_rast(y))), expected)
  expect_equal(vals(r_residuals(c(row_rast(x), row_rast(y)))), expected)
  expect_equal(vals(r_residuals(list(row_rast(x), row_rast(y)))), expected)
})

test_that("otsu() separates two groups", {
  x <- c(1, 2, 1, 2, 9, 10, 9, 10)
  expect_gt(otsu(x), 2)
  expect_lt(otsu(x), 9)
  expect_equal(otsu(row_rast(x, NA)), otsu(x))
  expect_error(otsu(c(1, 1)), "two different")

  # the same split as trying all possible cuts
  set.seed(1)
  x <- c(rnorm(200, 10, 2), rnorm(60, 25, 3))
  within <- purrr::map_dbl(sort(x)[-length(x)], \(t) {
    sum((x[x <= t] - mean(x[x <= t]))^2) + sum((x[x > t] - mean(x[x > t]))^2)
  })
  expect_equal(otsu(x, 2^12), sort(x)[which.min(within)], tolerance = 0.05)
})

test_that("r_change_reliability() counts the changes", {
  g <- expand.grid(first = 0:1, second = 0:1, total = 0:1)
  out <- r_change_reliability(row_rast(g$first), row_rast(g$second), row_rast(g$total))
  expect_equal(vals(out), rowSums(g))
  expect_equal(terra::levels(out)[[1]]$change[3], "reliable change")
  expect_error(r_change_reliability(row_rast(2), row_rast(1), row_rast(1)), "0 and 1")
})
