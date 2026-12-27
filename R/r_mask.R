#' Clean up a mask
#'
#' In a mask, cells with any value are "in" and `NA` cells are "out".
#'
#' * `r_mask_invert()` swaps the two.
#' * `r_mask_patches()` removes small patches.
#' * `r_mask_fill()` closes small holes.
#'
#' Patches and holes which touch the edge of the raster are treated like all
#' others, although they may continue outside.
#'
#' @param r mask raster with one layer
#' @param patch_size patches with fewer cells than this are removed
#' @param hole_size holes with up to this number of cells are filled
#' @param directions `8` if cells touching at a corner are connected, `4` if not
#' @param ... passed to [terra::writeRaster()]
#'
#' @return `r_mask_patches()` keeps the values of `r`, the other two functions
#'   return `1` and `NA`.
#' @order 1
#' @name r_mask
#'
#' @examples
#' m <- matrix(1, 5, 5)
#' m[3, 3] <- NA
#' r <- terra::rast(m)
#'
#' terra::global(r_mask_fill(r, hole_size = 1), "notNA")
#' terra::global(r_mask_invert(r), "notNA")
#' terra::global(r_mask_patches(r_mask_invert(r), patch_size = 2), "notNA")
NULL
