r <- make_rast(matrix(1:100, 10, byrow = TRUE))
names(r) <- "value"

test_that("r_crop() transforms, buffers and masks", {
  aoi <- st_square(sf::st_sfc(sf::st_point(c(5, 5)), crs = 32632), 2)
  expect_equal(as.vector(terra::ext(r_crop(r, aoi))), c(xmin = 3, xmax = 7, ymin = 3, ymax = 7))
  expect_equal(as.vector(terra::ext(r_crop(r, aoi, buffer = 1)))[["xmin"]], 2)

  aoi_ll <- sf::st_transform(aoi, 4326)
  expect_equal(dim(r_crop(r, sf::st_sf(id = 1, geometry = aoi_ll))), dim(r_crop(r, aoi)))

  circle <- sf::st_buffer(sf::st_sfc(sf::st_point(c(5, 5)), crs = 32632), 2)
  expect_true(anyNA(vals(r_crop(r, circle, mask = TRUE))))
  expect_error(r_crop(r, sf::st_sfc(sf::st_point(c(5, 5)))), "no CRS")
})

test_that("r_hasdata_*() find cells and layers", {
  x <- c(row_rast(1, NA, NA), row_rast(1, 2, NA), row_rast(NA_real_, NA, NA))
  expect_equal(r_hasdata_layer(x), 1:2)
  expect_equal(r_hasdata_cell(x), 1:2)
  expect_equal(r_hasdata_cell(x[[1:2]], na.rm = FALSE), 1)
})

test_that("r_vectorize() makes one polygon per connected area", {
  p <- r_vectorize(row_rast(1, 1, 2, 1))
  expect_equal(nrow(p), 3)
  expect_equal(sort(as.numeric(sf::st_area(p))), c(1, 1, 2))
  expect_true(all(sf::st_geometry_type(p) == "POLYGON"))
})

test_that("r_extract() joins the attributes", {
  p <- sf::st_sf(
    class = c("a", "b"),
    value = c(-1, -2),
    geometry = c(
      st_square(sf::st_sfc(sf::st_point(c(1, 9)), crs = 32632), 1),
      st_square(sf::st_sfc(sf::st_point(c(9.5, 0.5)), crs = 32632), 0.5)
    )
  )
  out <- r_extract(r, p)
  expect_equal(out$value, c(1, 2, 11, 12, 100))
  expect_equal(out$class, c("a", "a", "a", "a", "b"))
  expect_equal(out$value_attr, c(-1, -1, -1, -1, -2))
})

test_that("r_sample_training() gives the features of each class", {
  classes <- make_rast(matrix(rep(1:2, each = 50), 10))
  features <- c(classes * 10, classes * 100)
  names(features) <- c("red", "nir")
  set.seed(1)
  out <- r_sample_training(classes, features, 5)
  expect_equal(as.vector(table(out$class)), c(5, 5))
  expect_equal(out$red, as.numeric(as.character(out$class)) * 10)

  # coarse classes, fine features
  coarse <- terra::aggregate(classes, 5, "modal")
  out <- r_sample_training(coarse, features, 5)
  expect_equal(out$nir, as.numeric(as.character(out$class)) * 100)
})

test_that("r_predict() works for numbers, data frames and classes", {
  x <- row_rast(1, 2, NA, 4)
  names(x) <- "x"
  model <- stats::lm(y ~ x, data.frame(x = 1:3, y = c(2, 4, 6)))
  expect_equal(vals(r_predict(x, model)), c(2, 4, NA, 8))

  # a model like those from tidymodels
  model <- structure(list(), class = "geohelpers_test_model")
  registerS3method(
    "predict", "geohelpers_test_model",
    \(object, new_data, ...) {
      tibble::tibble(
        .pred_class = factor(ifelse(new_data$x > 1, "water", "forest"), c("forest", "water"))
      )
    },
    envir = asNamespace("stats")
  )
  out <- r_predict(x, model)
  expect_equal(vals(out), c(1, 2, NA, 2))
  expect_equal(terra::levels(out)[[1]]$prediction, c("forest", "water"))
})
