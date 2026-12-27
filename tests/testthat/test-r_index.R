# one cell, every band has another value
s2 <- terra::rast(nrows = 1, ncols = 1, nlyrs = 10, vals = c(1, 2, 3, 4, 5, 6, 8, 20, 5, 4))

test_that("indices are right", {
  names(s2) <- bandnames("s2")
  # blue 1, green 2, red 3, nir 8, swir1 5, swir2 4
  expected <- c(
    CIG = 8 / 2 - 1, CVI = 8 * 3 / 4, DSWI = (8 + 2) / (5 + 3),
    GLI = (4 - 3 - 1) / (4 + 3 + 1), NBR = 4 / 12, NDMI = 3 / 13, NDVI = 5 / 11,
    NDYI = 1 / 3, NGRDI = -1 / 5, RDVI = 5 / sqrt(11), RGI = 3 / 2
  )
  out <- r_vi(s2)
  expect_equal(names(out), names(expected))
  expect_equal(terra::values(out)[1, ], expected)
  expect_equal(r_vi(), names(expected))
})

test_that("bands can be given by number or name and override the names", {
  names(s2) <- bandnames("s2", lower = TRUE)
  expect_equal(vals(r_vi(s2, "ndvi", bands = c(nir = 8))), 17 / 23)
  expect_equal(vals(r_vi(s2, "ndvi", bands = c(nir = "nir2"))), 17 / 23)
  names(s2) <- paste0("band", 1:10)
  expect_equal(names(r_vi(s2, bands = c(red = 3, nir = 7))), c("NDVI", "RDVI"))
})

test_that("scale only changes RDVI", {
  names(s2) <- bandnames("s2")
  a <- terra::values(r_vi(s2))[1, ]
  b <- terra::values(r_vi(s2, scale = 100))[1, ]
  expect_equal(b[names(b) != "RDVI"], a[names(a) != "RDVI"])
  expect_equal(b[["RDVI"]], a[["RDVI"]] / 10)
})

test_that("mistakes give an error", {
  names(s2) <- bandnames("s2")
  expect_error(r_vi(s2, c("NDVI", "FOO")), "FOO")
  expect_error(r_vi(s2[[1:3]], "NDVI"), "nir")
  expect_error(r_vi(s2, "NDVI", bands = c(nir = 11)), "not in")
  expect_error(r_vi(stats::setNames(s2, paste0("x", 1:10))), "No bands")
  expect_error(r_vi(s2, "NDVI", overwrite = TRUE), "filename")
})

test_that("indices are written to disk", {
  names(s2) <- bandnames("s2")
  f <- fs::file_temp(ext = "tif")
  r_vi(s2, c("NDVI", "NBR"), filename = f)
  expect_equal(names(terra::rast(f)), c("NDVI", "NBR"))
  fs::file_delete(f)
})

test_that("r_dark_subtract() works per layer", {
  r <- c(row_rast(5, 7, NA), row_rast(20, 10, 30))
  names(r) <- c("a", "b")
  out <- r_dark_subtract(r)
  expect_equal(unname(terra::values(out)), cbind(c(0, 2, NA), c(10, 0, 20)), ignore_attr = TRUE)
  expect_equal(names(out), c("a", "b"))
  expect_equal(terra::values(r_dark_subtract(r, dark = c(1, 2)))[1, ], c(a = 4, b = 18))
  expect_error(r_dark_subtract(c(r, r), dark = 1:2), "per layer")
})
