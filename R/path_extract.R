#' Extract one part of a file name
#'
#' Splits the file name (without folder and extension) at `sep` and returns the
#' part at position `pos`.
#'
#' @param x character vector of paths or file names
#' @param pos position of the part
#' @param sep separator, a regular expression
#'
#' @return Character vector, `NA` where a name has fewer than `pos` parts.
#' @export
#'
#' @examples
#' path_extract("path/to/S2A_T31CDE_20200101T101010_L2A.tif", pos = 2)
path_extract <- function(x, pos = 1, sep = "_") {
  stopifnot(length(pos) == 1, pos >= 1)

  path_decompose(x)$name |>
    stringr::str_split(sep) |>
    purrr::map_chr(\(s) s[pos])
}
