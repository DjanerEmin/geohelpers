#' @rdname path_find
#' @export
path_tifs <- function(path = ".", pattern = NULL, negate = FALSE) {
  x <- path_find(path, regexp = "\\.tiff?$", ignore.case = TRUE)

  if (is.null(pattern)) {
    return(x)
  }
  x[stringr::str_detect(x, pattern, negate = negate)]
}
