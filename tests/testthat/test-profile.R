# end points of the profiles, relative to the vertex
ends <- function(p) {
  xy <- sf::st_coordinates(p)
  unname(xy[c(FALSE, TRUE), 1:2, drop = FALSE] - xy[c(TRUE, FALSE), 1:2, drop = FALSE])
}

test_that("left and right follow the direction of the line", {
  # east, west, north, south: the left side is north, south, west, east
  target <- list(c(1, 0), c(-1, 0), c(0, 1), c(0, -1))
  left <- list(c(0, 5), c(0, -5), c(-5, 0), c(5, 0))
  purrr::walk2(target, left, \(t, l) {
    p <- st_perpendicular(line(c(0, 0), t), d = 5)
    expect_equal(p$side, c("left", "right"))
    expect_equal(ends(p), rbind(l, -l), ignore_attr = TRUE)
  })
})

test_that("profiles are perpendicular and have the right length", {
  p <- st_perpendicular(line(c(0, 0), c(3, 4)), d = 10)
  e <- ends(p)
  expect_equal(drop(e %*% c(3, 4)), c(0, 0))
  expect_equal(as.numeric(sf::st_length(p)), c(10, 10))
  expect_equal(sf::st_crs(p), sf::st_crs(32632))
})

test_that("several lines are not connected", {
  x <- c(line(c(0, 0), c(1, 0)), line(c(100, 0), c(100, 1), c(100, 1), c(100, 2)))
  p <- st_perpendicular(x, 1)
  expect_equal(unique(p[["line"]]), 1:2)
  # the repeated vertex is skipped
  expect_equal(p$vertex[p$line == 2 & p$side == "left"], c(2, 4))
  expect_equal(nrow(st_perpendicular(sf::st_combine(x), 1)), nrow(p))
  expect_equal(nrow(st_perpendicular(x[1], 1, segmentize = 0.25)), 8)
  expect_error(st_perpendicular(sf::st_set_crs(sf::st_set_crs(x, NA), 4326), 1), "projected")
})

test_that("profile_extract() follows the direction of the line", {
  dem <- make_rast(matrix(rep(1:10, each = 5), 5))
  names(dem) <- "z"
  p <- sf::st_sf(side = "left", geometry = line(c(8.5, 2.5), c(5.5, 2.5)))
  out <- profile_extract(dem, p)
  expect_equal(names(out), c("profile", "side", "distance", "x", "y", "z"))
  expect_equal(out$distance, 0:3)
  expect_equal(out$z, c(9, 8, 7, 6))
  expect_equal(profile_extract(dem, p, step = 0.5, method = "bilinear")$z, seq(9, 6, -0.5))
})

test_that("profile_break() finds both edges", {
  distance <- seq(0, 60, by = 2)
  z <- pmin(pmax(distance - 20, 0), 20)
  expect_equal(profile_break(z, distance), 40, tolerance = 0.05)
  expect_equal(profile_break(z, distance, "concave"), 20, tolerance = 0.1)
  z[3] <- NA
  expect_equal(profile_break(z, distance), 40, tolerance = 0.05)
  expect_true(is.na(profile_break(1:5)))
})

test_that("profile_slope() uses the real distance", {
  expect_equal(profile_slope(0:30, 0:30, to = c(20, 30)), c(100, 100))
  expect_equal(profile_slope(c(5, 4, 3), c(0, 10, 20), to = c(15, 40)), c(-10, NA))
})


test_that("profile_slope returns NA for profiles without data", {
  expect_equal(profile_slope(rep(NA_real_, 4), 0:3, to = c(1, 2)), c(NA_real_, NA_real_))
  expect_equal(profile_slope(c(5, NA, NA), 0:2, to = 2), NA_real_)
})
