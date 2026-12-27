#' Insert a string into a file name
#'
#' @param x character vector of paths
#' @param string string to insert
#' @param pos the string is inserted *after* this part of the name. `0` puts it
#'   first, a number larger than the number of parts puts it last.
#' @param sep separator, taken literally
#'
#' @return Character vector of paths.
#' @export
#'
#' @examples
#' path_insert("path/file_name.tif", "foo", 1)
#' path_insert("path/file_name.tif", "foo", 0)
#' path_insert("path/file_name.tif", "foo", Inf)
path_insert <- function(x, string, pos = Inf, sep = "_") {
  parts <- path_decompose(x)

  parts$name <-
    stringr::str_split(parts$name, stringr::fixed(sep)) |>
    purrr::map_chr(\(s) {
      paste(append(s, string, after = min(pos, length(s))), collapse = sep)
    })

  path_compose(parts)
}
