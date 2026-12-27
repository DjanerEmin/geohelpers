# small raster from a matrix, 1 m cells, lower left corner at 0/0
make_rast <- function(m, crs = "EPSG:32632") {
  r <- terra::rast(m)
  terra::crs(r) <- crs
  r
}

# raster with one row, one column per value
row_rast <- function(...) {
  make_rast(matrix(c(...), nrow = 1))
}

vals <- function(r) unname(terra::values(r)[, 1])

to_matrix <- function(r) unname(terra::as.matrix(r, wide = TRUE))

line <- function(..., crs = 32632) {
  sf::st_sfc(sf::st_linestring(rbind(...)), crs = crs)
}

# temporary folder which is deleted at the end of the test
local_folder <- function(env = parent.frame()) {
  folder <- fs::dir_create(fs::file_temp("test"))
  do.call(on.exit, list(substitute(fs::dir_delete(f), list(f = folder)), add = TRUE), envir = env)
  folder
}
