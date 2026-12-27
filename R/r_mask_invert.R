#' @rdname r_mask
#' @order 2
#' @export
r_mask_invert <- function(r, ...) {
  as_rast(r) |>
    is.na() |>
    terra::ifel(1, NA) |>
    write_rast(...)
}
