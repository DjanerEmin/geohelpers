#' Reliability of a change over three dates
#'
#' Compares the change maps of the periods 1-2, 2-3 and 1-3. A real change
#' should show up in the long period and in one of the short ones.
#'
#' @details
#' The class is the number of periods in which a change was found:
#'
#' * 0 - reliable no change
#' * 1 - doubtful
#' * 2 - reliable change
#' * 3 - unreliable change
#'
#' @param first,second change maps (0 and 1) of the periods 1-2 and 2-3
#' @param total change map (0 and 1) of the whole period 1-3
#' @param ... passed to [terra::writeRaster()]
#'
#' @return Categorical raster.
#' @seealso [r_cva()] and [otsu()] to make the change maps
#' @export
#'
#' @examples
#' first <- terra::rast(nrows = 1, ncols = 4, vals = c(0, 1, 1, 1))
#' second <- terra::rast(nrows = 1, ncols = 4, vals = c(0, 0, 0, 1))
#' total <- terra::rast(nrows = 1, ncols = 4, vals = c(0, 0, 1, 1))
#' r_change_reliability(first, second, total)
r_change_reliability <- function(first, second, total, ...) {
  x <- as_rast(list(first, second, total))
  check_layers(x, 3)
  if (!all(terra::unique(x, incomparables = TRUE) |> unlist() %in% c(0, 1, NA))) {
    stop("The change maps must only contain 0 and 1.", call. = FALSE)
  }

  out <- sum(x)
  levels(out) <- data.frame(
    value = 0:3,
    change = c("reliable no change", "doubtful", "reliable change", "unreliable change")
  )
  write_rast(out, ...)
}
