# Clean up a mask

In a mask, cells with any value are "in" and `NA` cells are "out".

## Usage

``` r
r_mask_invert(r, ...)

r_mask_patches(r, patch_size = 30, directions = 8, ...)

r_mask_fill(r, hole_size, directions = 8, ...)
```

## Arguments

- r:

  mask raster with one layer

- ...:

  passed to
  [`terra::writeRaster()`](https://rspatial.github.io/terra/reference/writeRaster.html)

- patch_size:

  patches with fewer cells than this are removed

- directions:

  `8` if cells touching at a corner are connected, `4` if not

- hole_size:

  holes with up to this number of cells are filled

## Value

`r_mask_patches()` keeps the values of `r`, the other two functions
return `1` and `NA`.

## Details

- `r_mask_invert()` swaps the two.

- `r_mask_patches()` removes small patches.

- `r_mask_fill()` closes small holes.

Patches and holes which touch the edge of the raster are treated like
all others, although they may continue outside.

## Examples

``` r
m <- matrix(1, 5, 5)
m[3, 3] <- NA
r <- terra::rast(m)

terra::global(r_mask_fill(r, hole_size = 1), "notNA")
#>       notNA
#> lyr.1    25
terra::global(r_mask_invert(r), "notNA")
#>       notNA
#> lyr.1     1
terra::global(r_mask_patches(r_mask_invert(r), patch_size = 2), "notNA")
#>       notNA
#> lyr.1     0
```
