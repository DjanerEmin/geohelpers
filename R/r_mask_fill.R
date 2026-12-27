#' @rdname r_mask
#' @order 4
#' @export
r_mask_fill <- function(r, hole_size, directions = 8, ...) {
  r <- as_rast(r)
  hole <- patch_test(r_mask_invert(r), directions, \(count) count <= hole_size)

  terra::ifel(!is.na(r) | hole, 1, NA) |>
    stats::setNames(names(r)) |>
    write_rast(...)
}
