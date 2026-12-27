# Internal helpers ------------------------------------------------------------

# accept a SpatRaster, a file name or an old Raster* object
as_rast <- function(r) {
  if (inherits(r, "SpatRaster")) {
    return(r)
  }
  if (is.list(r)) {
    return(terra::rast(purrr::map(r, as_rast)))
  }
  terra::rast(r)
}


# accept sf, sfc or a file name
as_sf <- function(x) {
  if (inherits(x, "sf")) {
    return(x)
  }
  if (inherits(x, c("sfc", "SpatVector"))) {
    return(sf::st_as_sf(x))
  }
  if (is.character(x)) {
    return(sf::st_read(x, quiet = TRUE))
  }
  stop("`x` must be an sf object or the path to a vector file.", call. = FALSE)
}


# write only if a filename is given in ...
write_rast <- function(r, ...) {
  dots <- list(...)
  if (length(dots) == 0) {
    return(r)
  }
  if (is.null(dots$filename)) {
    stop("Give a `filename` to write the raster to disk.", call. = FALSE)
  }
  if (identical(dots$filename, "")) {
    return(r)
  }
  terra::writeRaster(r, ...)
}


# transform a vector to the crs of a raster (or other vector) if needed
match_crs <- function(x, to) {
  if (st_crs_equal(x, to)) {
    return(x)
  }
  if (is.na(sf::st_crs(x)) || is.na(sf::st_crs(to))) {
    stop("One of the objects has no CRS.", call. = FALSE)
  }
  sf::st_transform(x, sf::st_crs(to))
}


# one numeric value per date
date_number <- function(dates) {
  if (is.character(dates)) {
    dates <- as.Date(dates)
  }
  if (inherits(dates, "POSIXt")) {
    dates <- as.Date(dates)
  }
  as.numeric(dates)
}


need_package <- function(pkg, what) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    stop("Package '", pkg, "' is needed for ", what, ".", call. = FALSE)
  }
}


check_layers <- function(r, n) {
  if (terra::nlyr(r) != n) {
    stop("Expected ", n, " layer(s), got ", terra::nlyr(r), ".", call. = FALSE)
  }
}
