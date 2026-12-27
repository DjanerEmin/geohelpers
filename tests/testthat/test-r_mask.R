test_that("thresholds belong to the lower class, or the upper one", {
  r <- row_rast(1, 5, 6, 10, 20, NA)
  expect_equal(vals(r_reclassify_threshold(r, c(5, 10), 1:3)), c(1, 1, 2, 2, 3, NA))
  expect_equal(vals(r_reclassify_threshold(r, c(5, 10), 1:3, right = FALSE)), c(1, 2, 2, 3, 3, NA))
  expect_error(r_reclassify_threshold(r, 5, 1), "one value more")
  expect_error(r_reclassify_threshold(r, c(10, 5), 1:3), "increasing")
})

test_that("r_reclassify_quantile() gives classes of the same size", {
  r <- make_rast(matrix(1:20, 4))
  expect_equal(as.vector(table(vals(r_reclassify_quantile(r, 4)))), rep(5, 4))
  expect_error(r_reclassify_quantile(row_rast(1, 1, 1, 2), 4), "equal values")
})

test_that("r_harden() keeps one side of the threshold", {
  r <- row_rast(10, 45, 60, NA)
  expect_equal(vals(r_harden(r, 45)), c(1, 1, NA, NA))
  expect_equal(vals(r_harden(r, 45, above = TRUE)), c(NA, NA, 1, NA))
  expect_equal(vals(r_harden(r, 45, above = TRUE, right = FALSE, other = 0)), c(0, 1, 1, NA))
})

test_that("r_mask_invert() swaps data and NA", {
  expect_equal(vals(r_mask_invert(row_rast(0, 5, NA))), c(NA, NA, 1))
})

# two patches which touch at a corner (3 and 1 cells) and one with 2 cells
m <- rbind(
  c(7, 7, NA, NA, NA),
  c(7, NA, NA, NA, NA),
  c(NA, 8, NA, 9, 9)
)

test_that("r_mask_patches() removes small patches and keeps the values", {
  big <- m
  big[3, 4:5] <- NA
  expect_equal(to_matrix(r_mask_patches(make_rast(m), 3)), big)
  # with 4 directions the single cell is a patch of its own
  big[3, 2] <- NA
  expect_equal(to_matrix(r_mask_patches(make_rast(m), 3, directions = 4)), big)
})

test_that("r_mask_patches() returns the mask if nothing is too small", {
  expect_equal(to_matrix(r_mask_patches(make_rast(m), 1)), m)
})

test_that("r_mask_fill() fills holes up to the given size", {
  # one hole with 1 cell and one with 2 cells
  h <- matrix(1, 5, 7)
  h[2, 2] <- NA
  h[4, 4:5] <- NA
  r <- make_rast(h)

  one <- h
  one[2, 2] <- 1
  expect_equal(to_matrix(r_mask_fill(r, 1)), one)
  expect_equal(to_matrix(r_mask_fill(r, 2)), matrix(1, 5, 7))
  expect_equal(to_matrix(r_mask_fill(make_rast(matrix(1, 2, 2)), 2)), matrix(1, 2, 2))
})

test_that("r_smooth_modal() removes single cells but not the outline", {
  m <- matrix(1, 5, 5)
  m[3, 3] <- 2
  m[1, 1] <- NA
  expected <- matrix(1, 5, 5)
  expected[1, 1] <- NA
  expect_equal(to_matrix(r_smooth_modal(make_rast(m), 3)), expected)
  expect_equal(to_matrix(r_smooth_modal(make_rast(m))), expected)
  expect_error(r_smooth_modal(make_rast(m), 4))
})

test_that("results are written to disk", {
  f <- fs::file_temp(ext = "tif")
  r_mask_invert(row_rast(1, NA), filename = f, datatype = "INT1U")
  expect_equal(vals(terra::rast(f)), c(NA, 1))
  fs::file_delete(f)
})
