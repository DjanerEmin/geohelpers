#' Split a path into its parts and put it together again
#'
#' @param x for `path_decompose()` a character vector of paths, for
#'   `path_compose()` a data frame with the columns `dir`, `name` and `ext`
#'
#' @return `path_decompose()` returns a tibble with the columns `dir`, `name`
#'   and `ext`, `path_compose()` a character vector.
#' @order 1
#' @export
#'
#' @examples
#' x <- path_decompose(c("foo/bar.tif", "long/path/baz.txt"))
#' x
#'
#' x$dir <- "out"
#' path_compose(x)
path_decompose <- function(x) {
  tibble::tibble(
    dir = as.character(fs::path_dir(x)),
    name = as.character(fs::path_file(fs::path_ext_remove(x))),
    ext = fs::path_ext(x)
  )
}
