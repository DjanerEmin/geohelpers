#' @rdname path_decompose
#' @order 2
#' @export
path_compose <- function(x) {
  stopifnot(all(c("dir", "name", "ext") %in% names(x)))

  file <- ifelse(x$ext == "", x$name, paste0(x$name, ".", x$ext))
  ifelse(x$dir == ".", file, as.character(fs::path(x$dir, file)))
}
