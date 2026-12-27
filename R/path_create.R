#' Create folders
#'
#' Creates the folders (and their parents) if they do not exist and returns
#' their paths, so it can be used while building a file name.
#'
#' @param folder names of the folders to create
#' @param path parent folder
#'
#' @return The paths, invisibly.
#' @export
#'
#' @examples
#' out <- path_create("ndvi", fs::file_temp("project"))
#' unname(fs::dir_exists(out))
path_create <- function(folder, path = ".") {
  out <- fs::path(path, folder)
  fs::dir_create(out)
  invisible(out)
}
