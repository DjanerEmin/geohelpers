# Which cells or layers have data?

Which cells or layers have data?

## Usage

``` r
r_hasdata_cell(r, na.rm = TRUE)

r_hasdata_layer(r)
```

## Arguments

- r:

  raster

- na.rm:

  if `TRUE` a cell counts if it has data in at least one layer, if
  `FALSE` it needs data in all layers

## Value

`r_hasdata_cell()` returns cell numbers, `r_hasdata_layer()` layer
numbers.

## Examples

``` r
r <- terra::rast(nrows = 1, ncols = 3, nlyrs = 2,
                 vals = c(1, NA, 3, NA, NA, NA))
r_hasdata_cell(r)
#> [1] 1 3
r_hasdata_layer(r)
#> [1] 1
```
