test_that("fuzzy shapes are right", {
  expect_equal(fuzzy_membership(0:8, "trapezoid", c(1, 3, 5, 7)), c(0, 0, 0.5, 1, 1, 1, 0.5, 0, 0))
  expect_equal(fuzzy_membership(0:4, "triangular", c(0, 2, 4)), c(0, 0.5, 1, 0.5, 0))
  expect_equal(fuzzy_membership(c(-1, 0, 5, 20, 30, NA), "linear", 20), c(1, 1, 0.75, 0, 0, NA))
  expect_equal(fuzzy_membership(c(5, 7), "normal", c(5, 2)), c(1, exp(-0.5)))
  # vertical sides
  expect_equal(fuzzy_membership(c(-1, 0, 5, 6), "trapezoid", c(0, 0, 5, 5)), c(0, 1, 1, 0))
  expect_error(fuzzy_membership(1, "trapezoid", 1:3), "needs 4")
  expect_error(fuzzy_membership(1, "triangular", 3:1), "increasing")
})

test_that("fuzzy_membership() works on rasters", {
  r <- c(row_rast(0, 5, NA), row_rast(10, 20, 30))
  names(r) <- c("a", "b")
  out <- fuzzy_membership(r, "linear", 20)
  expect_equal(terra::values(out), cbind(a = c(1, 0.75, NA), b = c(0.5, 0, 0)))
})

test_that("ahp_weights() returns the weights of a consistent matrix", {
  w <- c(a = 0.6, b = 0.3, c = 0.1)
  out <- ahp_weights(outer(w, w, "/"))
  expect_equal(out$weights, w)
  expect_equal(out$consistency, 0)
})

test_that("ahp_weights() reports contradictions", {
  # a > b > c > a
  x <- matrix(c(1, 1 / 5, 5, 5, 1, 1 / 5, 1 / 5, 5, 1), 3)
  expect_gt(ahp_weights(x)$consistency, 0.1)
  expect_error(ahp_weights(matrix(c(1, 2, 2, 1), 2)), "must be 1 /")
})

test_that("r_weighted_sum() matches by name", {
  r <- c(row_rast(1, 0, NA), row_rast(0.5, 1, 1))
  names(r) <- c("slope", "roads")
  expect_equal(vals(r_weighted_sum(r, c(roads = 0.75, slope = 0.25))), c(0.625, 0.75, NA))
  expect_equal(vals(r_weighted_sum(r, c(0.25, 0.75))), c(0.625, 0.75, NA))
  expect_error(r_weighted_sum(r, c(roads = 0.75, foo = 0.25)), "do not match")
  expect_warning(r_weighted_sum(r, c(1, 1)), "sum up to 1")
})
