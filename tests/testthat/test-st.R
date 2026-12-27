pt <- \(..., crs = 32632) sf::st_sfc(purrr::map(list(...), sf::st_point), crs = crs)

test_that("bounding boxes", {
  x <- pt(c(0, 0), c(2, 3))
  expect_equal(as.numeric(sf::st_area(st_bbox_as_sfc(x))), 6)
  expect_equal(sf::st_crs(st_bbox_as_sfc(x)), sf::st_crs(32632))

  b <- st_bbox_transform(pt(c(5, 50), c(15, 55), crs = 4326), 3035)
  corners <- sf::st_bbox(sf::st_transform(pt(c(5, 50), c(15, 50), c(15, 55), c(5, 55), crs = 4326), 3035))
  # the sides are curved in the new crs, so the box is larger than the corners
  expect_true(b$xmin <= corners$xmin && b$ymin < corners$ymin)
  expect_equal(sf::st_crs(b), sf::st_crs(3035))
})

test_that("st_crs_equal() works for vector and raster", {
  expect_true(st_crs_equal(pt(c(0, 0)), row_rast(1)))
  expect_false(st_crs_equal(pt(c(0, 0)), pt(c(0, 0), crs = 4326)))
})

test_that("st_square() is centred", {
  b <- sf::st_bbox(st_square(pt(c(0, 0), c(10, 0), c(10, 10), c(0, 10)), 3))
  expect_equal(as.numeric(b), c(2, 2, 8, 8))
  expect_error(st_square(pt(c(0, 0), crs = 4326), 1), "projected")
})

test_that("st_remove_duplicates() keeps the attributes and other geometries", {
  x <- sf::st_sf(id = 1:3, geometry = pt(c(0, 0), c(0, 0), c(1, 1)))
  expect_equal(st_remove_duplicates(x)$id, c(1, 3))
  l <- c(line(c(0, 0), c(1, 1)), line(c(0, 0), c(1, 1)))
  expect_length(st_remove_duplicates(l), 1)
})

test_that("st_read_clip() clips without duplicates", {
  f <- fs::file_temp(ext = "gpkg")
  x <- sf::st_sf(id = 1:2, geometry = c(st_square(pt(c(0, 0)), 5), st_square(pt(c(100, 0)), 5)))
  sf::st_write(x, f, layer = "a", quiet = TRUE)
  expect_equal(nrow(st_read_clip(f)), 2)

  # two overlapping areas in another crs
  aoi <- c(st_square(pt(c(0, 0)), 2), st_square(pt(c(1, 0)), 2)) |> sf::st_transform(4326)
  out <- st_read_clip(f, "a", aoi)
  expect_equal(out$id, 1)
  expect_equal(as.numeric(sf::st_area(out)), 5 * 4, tolerance = 1e-3)
  fs::file_delete(f)
})

test_that("st_read_kml() reads kml and kmz with several layers", {
  folder <- local_folder()
  kml <- fs::path(folder, "My.File.KML")
  writeLines(c(
    '<?xml version="1.0" encoding="UTF-8"?>',
    '<kml xmlns="http://www.opengis.net/kml/2.2"><Document>',
    "<Folder><name>one</name><Placemark><name>a</name><Point><coordinates>10,50</coordinates></Point></Placemark></Folder>",
    "<Folder><name>two</name><Placemark><name>b</name><Point><coordinates>11,51</coordinates></Point></Placemark></Folder>",
    "</Document></kml>"
  ), kml)
  expect_equal(st_read_kml(kml)$Name, c("a", "b"))

  skip_if(Sys.which("zip") == "")
  kmz <- fs::path(folder, "test.kmz")
  before <- fs::dir_ls(".")
  utils::zip(kmz, kml, flags = "-jq")
  expect_equal(st_read_kml(kmz)$Name, c("a", "b"))
  expect_equal(fs::dir_ls("."), before)
  expect_error(st_read_kml("x.shp"), "kml or kmz")
})

test_that("utm_zone() knows zones, hemispheres and exceptions", {
  expect_equal(utm_zone(c(6, 5.99, -180, 180, 179.9), rep(24, 5)), c("32N", "31N", "1N", "1N", "60N"))
  expect_equal(utm_zone(c(-70, 11), c(-33, 48), epsg = TRUE), c(32719L, 32632L))
  # Bergen, Svalbard and the pole
  expect_equal(utm_zone(c(5, 8, 20, 10), c(60, 78, 78, 89)), c("32N", "31N", "33N", NA))
  expect_equal(utm_zone(sf::st_transform(pt(c(15, 50), crs = 4326), 3035)), "33N")
  r <- terra::rast(xmin = 8, xmax = 10, ymin = -2, ymax = -1, crs = "EPSG:4326")
  expect_equal(utm_zone(r), "32S")
})
