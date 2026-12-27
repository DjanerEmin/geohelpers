#' @rdname r_mask
#' @order 3
#' @export
r_mask_patches <- function(r, patch_size = 30, directions = 8, ...) {
  r <- as_rast(r)
  small <- patch_test(r, directions, \(count) count < patch_size)

  terra::ifel(small, NA, r) |>
    stats::setNames(names(r)) |>
    write_rast(...)
}
