#' Find Sentinel-2 files by tile and date
#'
#' Searches a folder with Sentinel-2 rasters and filters them by the tile and
#' the date in the file name.
#'
#' To search by location, intersect your area with a layer of the tile
#' polygons first and pass the tile names on.
#'
#' @param path folder to search in, including its subfolders
#' @param tile character vector of tiles, with or without the leading `T`.
#'   `NULL` keeps all tiles.
#' @param from,to first and last date (both included), as `Date` or
#'   `"yyyy-mm-dd"`. `NULL` means no limit.
#'
#' @return Character vector of paths, sorted by date. Empty if nothing matches.
#' @export
#'
#' @examples
#' folder <- path_create("s2", fs::file_temp())
#' fs::file_create(fs::path(folder, c(
#'   "S2A_T31CDE_20200131T101010.tif",
#'   "S2A_T31CDE_20200630T101010.tif",
#'   "S2A_T33CDE_20200630T101010.tif"
#' )))
#' path_s2(folder, tile = "31CDE", from = "2020-06-01") |> fs::path_file()
path_s2 <- function(path, tile = NULL, from = NULL, to = NULL) {
  if (!all(fs::dir_exists(path))) {
    stop("`path` does not exist.", call. = FALSE)
  }
  files <- path_tifs(path)
  dates <- path_date(files)
  keep <- rep(TRUE, length(files))

  if (!is.null(tile)) {
    tile <- paste0("T", stringr::str_remove(toupper(tile), "^T"))
    keep <- keep & path_tile(files) %in% tile
  }
  if (!is.null(from)) {
    keep <- keep & !is.na(dates) & dates >= as.Date(from)
  }
  if (!is.null(to)) {
    keep <- keep & !is.na(dates) & dates <= as.Date(to)
  }

  files[keep][order(dates[keep])]
}
