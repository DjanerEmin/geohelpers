#' Read a KML or KMZ file
#'
#' Reads all layers of the file.
#'
#' @param file path to a `.kml` or `.kmz` file
#'
#' @return sf object. If the layers have different attributes, only the common
#'   ones are kept.
#' @export
#'
#' @examples
#' file <- fs::file_temp(ext = "kml")
#' p <- sf::st_sf(Name = "a", geometry = sf::st_sfc(sf::st_point(c(10, 50)), crs = 4326))
#' sf::st_write(p, file, quiet = TRUE)
#' st_read_kml(file)
st_read_kml <- function(file) {
  ext <- tolower(fs::path_ext(file))
  if (!ext %in% c("kml", "kmz")) {
    stop("`file` must be a kml or kmz file.", call. = FALSE)
  }

  if (ext == "kmz") {
    folder <- fs::dir_create(fs::file_temp("kmz"))
    on.exit(fs::dir_delete(folder))
    utils::unzip(file, exdir = folder)
    file <- fs::dir_ls(folder, regexp = "\\.kml$", ignore.case = TRUE, recurse = TRUE)
    if (length(file) == 0) {
      stop("There is no kml in the kmz file.", call. = FALSE)
    }
  }

  layers <- purrr::map(file, \(f) {
    purrr::map(sf::st_layers(f)$name, \(l) sf::read_sf(f, layer = l))
  }) |>
    unname() |>
    purrr::list_flatten()

  if (length(layers) == 1) {
    return(layers[[1]])
  }
  common <- purrr::reduce(purrr::map(layers, names), intersect)
  do.call(rbind, purrr::map(layers, \(x) x[common]))
}
