#' Find files recursively
#'
#' `path_find()` searches all subfolders and does not fail if access to one of
#' them is denied. `path_tifs()` is a shorthand for GeoTIFF files.
#'
#' @param path folder to search in
#' @param regexp regular expression the full path has to match
#' @param pattern optional regular expression to filter the tifs further
#' @param negate keep the tifs which do *not* match `pattern`
#' @param ... further arguments to [fs::dir_ls()]
#'
#' @return Character vector of paths (`fs_path`).
#' @export
#'
#' @examples
#' folder <- fs::file_temp("tifs")
#' path_create(c("a", "b"), folder)
#' fs::file_create(fs::path(folder, c("a/x_ndvi.tif", "b/y_dswi.tif", "b/y.txt")))
#'
#' path_find(folder, regexp = "txt$") |> fs::path_file()
#' path_tifs(folder) |> fs::path_file()
#' path_tifs(folder, "ndvi") |> fs::path_file()
#' path_tifs(folder, "ndvi", negate = TRUE) |> fs::path_file()
path_find <- function(path = ".", regexp = NULL, ...) {
  fs::dir_ls(path, regexp = regexp, recurse = TRUE, fail = FALSE, ...)
}
