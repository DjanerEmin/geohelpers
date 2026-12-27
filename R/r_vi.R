# different spellings of the same band
band_alias <- c(
  b = "blue", blue = "blue",
  g = "green", green = "green",
  r = "red", red = "red",
  nir = "nir", nir1 = "nir",
  swir1 = "swir1", swir2 = "swir2"
)


# The argument names are the bands an index needs.
# swir1 is the band at about 1.6 um, swir2 the one at about 2.2 um.
index_formulas <- list(
  CIG = \(nir, green) nir / green - 1,
  CVI = \(nir, red, green) nir * red / green^2,
  DSWI = \(nir, green, swir1, red) (nir + green) / (swir1 + red),
  GLI = \(green, red, blue) (2 * green - red - blue) / (2 * green + red + blue),
  NBR = \(nir, swir2) (nir - swir2) / (nir + swir2),
  NDMI = \(nir, swir1) (nir - swir1) / (nir + swir1),
  NDVI = \(nir, red) (nir - red) / (nir + red),
  NDYI = \(green, blue) (green - blue) / (green + blue),
  NGRDI = \(green, red) (green - red) / (green + red),
  RDVI = \(nir, red) (nir - red) / sqrt(nir + red),
  RGI = \(red, green) red / green
)


#' Spectral indices
#'
#' Calculates one or more spectral indices. The bands are found by the layer
#' names of `r` (see [bandnames()]) or given in `bands`. Run `r_vi()` without
#' arguments to see which indices are available.
#'
#' @details
#' | Index | Formula |
#' |---|---|
#' | CIG | nir / green - 1 |
#' | CVI | nir * red / green^2 |
#' | DSWI | (nir + green) / (swir1 + red) |
#' | GLI | (2 green - red - blue) / (2 green + red + blue) |
#' | NBR | (nir - swir2) / (nir + swir2) |
#' | NDMI | (nir - swir1) / (nir + swir1) |
#' | NDVI | (nir - red) / (nir + red) |
#' | NDYI | (green - blue) / (green + blue) |
#' | NGRDI | (green - red) / (green + red) |
#' | RDVI | (nir - red) / sqrt(nir + red) |
#' | RGI | red / green |
#'
#' `swir1` is the band at about 1.6 um (Sentinel-2 B11) and `swir2` the one at
#' about 2.2 um (B12). With the names of `bandnames("s2")`, `nir` is `NIR1`
#' (B8).
#'
#' @param r raster with one layer per band
#' @param indices character vector of indices. `NULL` calculates all indices
#'   for which the bands are available.
#' @param bands named vector with the layer (number or name) of each band, for
#'   example `c(red = 3, nir = 8)`. It overrides the layer names of `r`.
#' @param scale the values are divided by this number first. Use `10000` for
#'   reflectance stored as integer. It only matters for RDVI, the other indices
#'   are ratios.
#' @param ... passed to [terra::writeRaster()]
#'
#' @return Raster with one layer per index. Without `r`, the names of the
#'   available indices.
#' @export
#'
#' @examples
#' r_vi()
#'
#' r <- terra::rast(nrows = 2, ncols = 2, nlyrs = 4, vals = 1:16)
#' names(r) <- bandnames("rgbnir")
#' r_vi(r, "NDVI")
#'
#' # without layer names
#' r_vi(terra::rast(r, vals = 1:16), "NDVI", bands = c(red = 1, nir = 4))
r_vi <- function(r, indices = NULL, bands = NULL, scale = 1, ...) {
  if (missing(r)) {
    return(names(index_formulas))
  }
  r <- as_rast(r)

  # which layer is which band?
  layers <- stats::setNames(
    seq_len(terra::nlyr(r)),
    unname(band_alias[tolower(names(r))])
  )
  layers <- layers[!is.na(names(layers)) & !duplicated(names(layers))]

  if (!is.null(bands)) {
    nm <- unname(band_alias[tolower(names(bands))])
    if (length(nm) == 0 || anyNA(nm)) {
      stop(
        "`bands` must be named with: ",
        paste(unique(band_alias), collapse = ", "),
        call. = FALSE
      )
    }
    if (is.character(bands)) {
      bands <- match(bands, names(r))
    }
    if (anyNA(bands) || !all(bands %in% seq_len(terra::nlyr(r)))) {
      stop("`bands` refers to layers which are not in `r`.", call. = FALSE)
    }
    layers[nm] <- unname(bands)
  }

  needs <- purrr::map(index_formulas, \(f) names(formals(f)))
  possible <- names(needs)[purrr::map_lgl(needs, \(b) all(b %in% names(layers)))]

  if (is.null(indices)) {
    indices <- possible
    if (length(indices) == 0) {
      stop("No bands found. Set the layer names or use `bands`.", call. = FALSE)
    }
  }
  indices <- toupper(indices)
  unknown <- setdiff(indices, names(index_formulas))
  if (length(unknown) > 0) {
    stop("Unknown index: ", paste(unknown, collapse = ", "), call. = FALSE)
  }
  missing_bands <- setdiff(unlist(needs[indices]), names(layers))
  if (length(missing_bands) > 0) {
    stop(
      "Band(s) not found: ", paste(missing_bands, collapse = ", "),
      ". Set the layer names or use `bands`.",
      call. = FALSE
    )
  }

  out <-
    purrr::map(indices, \(i) {
      x <- purrr::map(needs[[i]], \(b) r[[layers[[b]]]] / scale)
      do.call(index_formulas[[i]], stats::setNames(x, needs[[i]]))
    }) |>
    terra::rast()
  names(out) <- indices

  write_rast(out, ...)
}
